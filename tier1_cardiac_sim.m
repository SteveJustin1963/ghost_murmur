% Ghost Murmur Tier 1 — Cardiac Magnetometry Signal Chain Simulation
% Octave compatible
% Run: octave cardiac_sim.m

%% ── Parameters ───────────────────────────────────────────────────────────────
fs        = 1000;           % sample rate (Hz)
T         = 30;             % simulation duration (s)
t         = 0:1/fs:T-1/fs; % time vector
N         = length(t);

f_heart   = 1.1;            % heart rate ~66 bpm
baseline  = 0.20;           % gradiometer sensor separation (m)
r1        = 0.30;           % sensor 1 distance from heart (m)
r2        = r1 + baseline;  % sensor 2 distance

mu0       = 4*pi*1e-7;
m_heart   = 4e-11;          % cardiac magnetic moment (A·m²)

%% ── 1. Cardiac magnetic field at each sensor ─────────────────────────────────
% Dipole field on-axis: B = (µ0/4π)(2m/r³)
B1 = (mu0/(4*pi)) * (2*m_heart) / r1^3;   % ~1.0 pT
B2 = (mu0/(4*pi)) * (2*m_heart) / r2^3;   % ~0.4 pT

% Simplified MCG waveform: fundamental + 2nd harmonic
cardiac_wave  = sin(2*pi*f_heart*t) + 0.3*sin(4*pi*f_heart*t + 0.5);
cardiac_wave  = cardiac_wave / max(abs(cardiac_wave));

sig1 = B1 * cardiac_wave;
sig2 = B2 * cardiac_wave;

fprintf('Cardiac field — sensor 1: %.2f pT,  sensor 2: %.2f pT\n', B1*1e12, B2*1e12);

%% ── 2. Earth field + slow drift ──────────────────────────────────────────────
B_earth  = 50e-6;                           % 50 µT
drift    = 10e-9 * sin(2*pi*0.01*t);        % 10 nT/s environmental drift
earth    = B_earth + drift;                 % identical on both sensors

%% ── 3. Independent 1/f noise on each sensor ─────────────────────────────────
% Generate via inverse-FFT shaping: PSD ∝ 1/f
noise_rms = 10e-12;                         % 10 pT RMS (realistic fluxgate)

f_ax = (0:N-1) * (fs/N);
f_ax(1) = 1;                                % avoid /0
pink = 1 ./ sqrt(f_ax);
pink(1) = 0;

rand1 = randn(1,N) + 1j*randn(1,N);
rand2 = randn(1,N) + 1j*randn(1,N);
noise1 = noise_rms * real(ifft(pink .* rand1));
noise2 = noise_rms * real(ifft(pink .* rand2));

%% ── 4. Composite sensor measurements ────────────────────────────────────────
meas1 = sig1 + earth + noise1;
meas2 = sig2 + earth + noise2;

%% ── 5. Gradiometer (simple difference) ──────────────────────────────────────
% Earth field (common mode) cancels; cardiac gradient survives
grad = meas1 - meas2;

B_grad = B1 - B2;
fprintf('Cardiac gradient signal: %.3f pT\n', B_grad*1e12);

%% ── 6. Lock-in detection at f_heart ─────────────────────────────────────────
ref_i = sin(2*pi*f_heart*t);   % in-phase reference
ref_q = cos(2*pi*f_heart*t);   % quadrature reference

mixed_i = grad .* ref_i;
mixed_q = grad .* ref_q;

% Low-pass filter: moving average, time constant = 2 s
tc  = 2;
win = round(tc * fs);
lpf = ones(1, win) / win;

li_i   = conv(mixed_i, lpf, 'same');
li_q   = conv(mixed_q, lpf, 'same');
li_amp = 2 * sqrt(li_i.^2 + li_q.^2);   % recovered amplitude envelope

%% ── 7. SNR estimate ──────────────────────────────────────────────────────────
idx          = round(N/3) : round(2*N/3);
sig_power    = mean(li_amp(idx).^2);
noise_power  = var(grad(idx));
SNR_dB       = 10*log10(sig_power / noise_power);

fprintf('Recovered cardiac amplitude: %.3f pT RMS\n', rms(li_amp(idx))*1e12);
fprintf('SNR after lock-in: %.1f dB\n', SNR_dB);
if SNR_dB > 10
  fprintf('>> PASS: SNR sufficient — proceed to hardware\n');
else
  fprintf('>> FAIL: SNR too low — increase baseline or reduce noise\n');
end

%% ── 8. Plots ─────────────────────────────────────────────────────────────────
figure(1); clf;

subplot(4,1,1);
plot(t(1:2000), meas1(1:2000)*1e6);
ylabel('µT'); title('Sensor 1 Raw — Earth field dominates');
grid on;

subplot(4,1,2);
plot(t(1:2000), grad(1:2000)*1e12);
ylabel('pT'); title('Gradiometer Output — Earth field cancelled, cardiac visible');
grid on;

subplot(4,1,3);
plot(t, li_amp*1e12);
ylabel('pT'); title(sprintf('Lock-in Amplitude — cardiac envelope (SNR = %.1f dB)', SNR_dB));
xlabel('Time (s)'); grid on;

subplot(4,1,4);
[psd, f_psd] = pwelch(grad, hanning(2048), 1024, 2048, fs);
semilogy(f_psd, sqrt(psd)*1e12);
xlabel('Hz'); ylabel('pT/√Hz');
title(sprintf('Gradiometer PSD — cardiac peak at %.1f Hz', f_heart));
xlim([0 10]); grid on;
