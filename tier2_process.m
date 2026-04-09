% Ghost Murmur Tier 2 — Fluxgate Gradiometer Post-Processing
% Octave compatible
%
% Requires: capture.csv from tier2_gradiometer.ino serial output
% Capture: cat /dev/ttyUSB0 > capture.csv  (Ctrl+C after 30s)
% Run:     octave tier2_process.m

%% ── Load and convert ─────────────────────────────────────────────────────────
if ~exist('capture.csv', 'file')
  error('capture.csv not found. Run: cat /dev/ttyUSB0 > capture.csv (30s)');
end

raw  = csvread('capture.csv', 1, 0);   % skip header row
t_ms = raw(:,1);
s1   = raw(:,2:4);    % XYZ sensor 1 (raw LSB)
s2   = raw(:,5:7);    % XYZ sensor 2 (raw LSB)

% Convert LSB → Tesla: ±1.3G range → 1090 LSB/Gauss, 1 Gauss = 100 µT
lsb2T = 1e-4 / 1090;
s1_T  = s1 * lsb2T;
s2_T  = s2 * lsb2T;

%% ── Resample to uniform 100 Hz grid ─────────────────────────────────────────
fs  = 100;
t   = (t_ms - t_ms(1)) * 1e-3;    % ms → s
t_u = (0 : 1/fs : t(end))';
s1u = zeros(length(t_u), 3);
s2u = zeros(length(t_u), 3);
for i = 1:3
  s1u(:,i) = interp1(t, s1_T(:,i), t_u, 'linear');
  s2u(:,i) = interp1(t, s2_T(:,i), t_u, 'linear');
end
N = length(t_u);

%% ── Select axis (Z = perpendicular to chest wall) ────────────────────────────
ch = 3;
c1 = s1u(:,ch)';
c2 = s2u(:,ch)';

%% ── Gradiometer: cancel common-mode Earth field ──────────────────────────────
grad = c1 - c2;

%% ── High-pass at 0.5 Hz — remove residual DC and slow drift ─────────────────
[b,a]   = butter(2, 0.5/(fs/2), 'high');
grad_hp = filtfilt(b, a, grad);

%% ── Lock-in detection ────────────────────────────────────────────────────────
% Set f_heart to your actual heart rate (bpm / 60)
f_heart = 1.1;    % ~66 bpm — adjust to match your heart rate

ref_i = sin(2*pi*f_heart*t_u');
ref_q = cos(2*pi*f_heart*t_u');

tc  = 3;                      % lock-in time constant (s) — increase for more noise rejection
win = round(tc * fs);
lpf = ones(1, win) / win;

li_i   = conv(grad_hp .* ref_i, lpf, 'same');
li_q   = conv(grad_hp .* ref_q, lpf, 'same');
li_amp = 2 * sqrt(li_i.^2 + li_q.^2);

%% ── SNR ──────────────────────────────────────────────────────────────────────
idx    = round(N/3) : round(2*N/3);
SNR_dB = 10*log10(mean(li_amp(idx).^2) / var(grad_hp(idx)));

fprintf('Sensor 1 DC offset:  %.2f µT\n',  mean(c1)*1e6);
fprintf('Sensor 2 DC offset:  %.2f µT\n',  mean(c2)*1e6);
fprintf('Gradiometer RMS:     %.2f nT\n',  rms(grad_hp(idx))*1e9);
fprintf('Lock-in amplitude:   %.2f pT RMS\n', rms(li_amp(idx))*1e12);
fprintf('SNR after lock-in:   %.1f dB\n',  SNR_dB);
if SNR_dB > 6
  fprintf('>> PASS — cardiac signal detected\n');
else
  fprintf('>> WEAK — move sensor closer or increase tc\n');
end

%% ── Plots ────────────────────────────────────────────────────────────────────
figure(1); clf;

subplot(4,1,1);
plot(t_u, c1*1e6, 'b', t_u, c2*1e6, 'r');
legend('Sensor 1','Sensor 2'); ylabel('µT');
title('Raw Z-axis — Earth field dominant'); grid on;

subplot(4,1,2);
plot(t_u, grad*1e9);
ylabel('nT'); title('Gradiometer (S1 - S2) — Earth field cancelled'); grid on;

subplot(4,1,3);
plot(t_u, grad_hp*1e12);
ylabel('pT'); title('HP filtered gradiometer — cardiac band'); grid on;

subplot(4,1,4);
plot(t_u, li_amp*1e12);
ylabel('pT'); xlabel('Time (s)');
title(sprintf('Lock-in Amplitude at %.2f Hz — SNR = %.1f dB', f_heart, SNR_dB));
grid on;
