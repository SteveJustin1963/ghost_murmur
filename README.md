--resume e495be8e-6016-4d68-a2fc-00d336936d45 

# Summary
## Overview: 'Ghost Murmur' Technology
The CIA successfully deployed a secretive new technology dubbed **"Ghost Murmur"** to locate a downed U.S. airman—identified as "Dude 44 Bravo"—who was hiding from Iranian forces in a mountain crevice. Developed by Lockheed Martin’s **Skunk Works**, the tool represents a significant leap in search-and-rescue capabilities.

---

## Technical Specifications
The system utilizes advanced physics to detect biological signatures at extreme distances:
* **Quantum Magnetometry:** Uses microscopic defects in synthetic diamonds to detect the unique electromagnetic "fingerprint" of a human heartbeat.
* **AI Integration:** Pairs the sensor data with software to isolate a single heart rhythm from environmental background noise.
* **Operational Range:** President Trump claimed the CIA located the airman from **40 miles away**.
* **Deployment:** Currently tested on Black Hawk helicopters, with future integration planned for F-35 fighter jets.

---

## Ideal Conditions for Use
While powerful, the technology is currently optimized for specific environments:
* **Low Interference:** Works best in remote areas with minimal "human clutter" or electromagnetic noise (e.g., deserts).
* **Secondary Confirmation:** During this mission, operators used thermal contrast at night to verify the heartbeat signal.
* **Processing Time:** The technology requires significant time to process data and is not yet "omniscient" or instantaneous.

---

## Mission Context
* **The Rescue:** The airman was hiding in southern Iran for two days following the crash of his F-15. 
* **The Breakthrough:** While a standard emergency beacon (CSEL) provided a general area, Ghost Murmur provided the **precise coordinates** needed for extraction.
* **Official Confirmation:** CIA Director John Ratcliffe and President Trump alluded to the breakthrough during a White House briefing on April 6, 2026, marking the first known operational use of the tool.
  

# Tech
Long-range quantum magnetometry is an advanced, highly sensitive sensing technology designed to detect extremely faint magnetic fields over long distances by leveraging principles of quantum mechanics. It is generally used to identify the unique magnetic signatures of objects or individuals, often for military, navigation, or geological purposes. 
Key Aspects and Technologies


# Operating Principle: 
Unlike traditional magnetometers (e.g., hall effect or fluxgate) that use classical electronics, these devices utilize quantum coherence, spin states, and entanglement to achieve superior sensitivity. Common types include Nitrogen-Vacancy (NV) centers in diamond and Optically Pumped Magnetometers (OPMs), which can detect fields in the femtotesla (
    Tesla) to nanotesla range.
    "Ghost Murmur" Technology: Recently, reports have highlighted a classified tool named "Ghost Murmur," developed by Lockheed Martin Skunk Works. It reportedly uses long-range quantum magnetometry to detect the magnetic signature of a human heartbeat from miles away, paired with AI to filter background noise.

# Application Areas:
        Defense & Surveillance: Detecting submarines' magnetic signatures from aircraft, locating underground bunkers, and identifying camouflaged weapons.
        Rescue Operations: Finding lost personnel (such as downed airmen) in remote environments by detecting their bio-magnetic field.
        Navigation: SandboxAQ's AQNav, for instance, provides unjammable navigation by comparing magnetic data against a map.
    Advantage: These sensors can operate at room temperature (specifically NV-based sensors), unlike older, highly sensitive sensors (like SQUIDs) that require cryogenic cooling. 

# Challenges and Scientific Skepticism
While the technology offers immense potential for security and defense, its reported ability to detect human heartbeats from "40 miles away" (as claimed in some reports regarding a US airman rescue in Iran) has been met with skepticism from some scientific experts, who suggest it falls outside conventional understanding of signal decay (which follows a
rule). The technology is known to be most effective in remote, low-clutter, and quiet magnetic environments. 

Long-range quantum magnetometry is a field of quantum sensing that uses the quantum properties of subatomic particles to detect and measure extremely weak magnetic fields at distances significantly greater than classical sensors. While standard magnetometers might detect a car at 10 metres, quantum systems aim for ranges measured in kilometres or even miles for specific high-value targets like submarines or human heartbeats. [1, 2, 3, 4] 

[Quantum magnetic gradiometer with entangled twin light beams ...](https://www.science.org/doi/10.1126/sciadv.adg1760)
[Quantum Magnetometer - Kwan-tek](https://www.kwan-tek.com/solutions/quantum-magnetometer/)
[Quantum Scale Sensors used to Measure Planetary Scale ...](https://science.nasa.gov/science-research/science-enabling-technology/technology-highlights/quantum-scale-sensors-used-to-measure-planetary-scale-magnetic-fields/)

## Key Technologies
Modern long-range systems rely on several core quantum platforms:

* Nitrogen-Vacancy (NV) Centers in Diamond: Uses microscopic defects in synthetic diamonds to detect fields with high spatial resolution. These sensors can operate at room temperature and have been recently highlighted in advanced search-and-rescue tools.
* Optically Pumped Magnetometers (OPMs): Measures the precession of atomic spins (e.g., rubidium or cesium) using lasers. They can achieve femtotesla sensitivity without the need for cryogenic cooling.
* SQUIDs (Superconducting Quantum Interference Devices): Leveraging superconducting loops, these are traditionally the most sensitive but often require bulky cryogenic systems, limiting their portability for certain long-range field applications. [3, 5, 6, 7, 8] 

## Build Stack (Ghost Murmur-Class System)

### Sensor Core
- **NV-center diamond** — synthetic diamond with nitrogen-vacancy defects; the primary quantum sensing element
- **Microwave source** — drives spin state transitions in NV centers (typically 2.87 GHz)
- **532 nm laser** — optically pumps the NV centers to initialize spin state
- **Photodetector** — reads fluorescence output (spin-state dependent)
- **Magnetic shielding** — mu-metal enclosure to isolate sensor from local EM noise

### Signal Processing
- **Lock-in amplifier** — extracts weak periodic signal (heartbeat ~1 Hz) from noise floor
- **Gradiometer configuration** — two sensors differenced to cancel common-mode noise (Earth's field, vibration)
- **AI/ML inference** — pattern matching to isolate cardiac rhythm from geomagnetic background; likely a trained RNN or transformer on time-series magnetic data
- **FPGA or DSP** — real-time signal processing pipeline

### Platform
- **Magnetically quiet platform** — helicopter or drone with non-ferromagnetic airframe (composite)
- **Vibration isolation** — NV sensors are sensitive to mechanical noise
- **GPS/IMU** — for precise positioning when triangulating signal source

### Supporting Physics
- **Optically Pumped Magnetometers (OPMs)** as backup/complement — cesium or rubidium vapor cells for femtotesla sensitivity
- **SQUID array** (optional) — highest sensitivity but needs cryogenic cooling (4K)

### Range Reality Check
The 40-mile claim conflicts with the **inverse cube law** for magnetic dipoles — field strength drops as 1/r³. At 64 km, a human heart's ~1 pT field would be ~10⁻³⁰ T at the sensor, roughly 15 orders of magnitude below any known sensor floor. Realistic classified capability is likely much shorter range, combined with corroborating sensors (thermal, SIGINT from the CSEL beacon).

## Lab Replication Guide

A tiered approach — cheapest first, same signal chain as Ghost Murmur:

### Tier 1 — Software Simulation (free)
Model the full signal chain in Octave before touching hardware:
- Cardiac field as a magnetic dipole (~1 pT at 30 cm)
- Add Earth's background (~50 µT) + 1/f noise floor
- Implement digital gradiometer (difference two sensors)
- Apply lock-in detection at ~1 Hz (heart rate)
- Verify SNR is achievable

### Tier 2 — Classical Proof of Concept (~$50–200)
Prove the signal processing chain works with off-the-shelf parts:
- Two **HMC5883L** or **LSM303** fluxgate magnetometers as a gradiometer pair (~$5 each)
- Separate by ~20 cm on a rigid non-magnetic rod
- Press against chest, subtract outputs → common-mode Earth field cancels
- Arduino/ESP32 for ADC + serial, Octave for lock-in filter
- **Goal:** detect heartbeat at contact range — real MCG, just classical not quantum

### Tier 3 — OPM-Based Quantum MCG (~$500–2k DIY)
Optically pumped magnetometers are the most accessible quantum path:
- **Rubidium vapor cell** (Thorlabs or TeachSpin, ~$300)
- 780 nm or 795 nm laser diode to pump it
- Helmholtz coils to null Earth's field (~3 pairs, hand-wound)
- Photodetector + lock-in amp (SR830 used ~$500, or DIY with AD630)
- **Sensitivity:** ~10 fT/√Hz achievable — enough for MCG at 5–10 cm
- QuSpin QZFM sensor module (~$8k) packages this entirely if budget allows

### Tier 4 — NV-Center Diamond (~$1–5k)
The actual Ghost Murmur sensor type:
- **Type Ib diamond** with NV centers (Element Six, ~$200–500 for small sample)
- **532 nm DPSS laser** to pump (~$100–300 used)
- **2.87 GHz microwave source** — ADF4351 synthesizer (~$30) or hacked WiFi/BT module
- Photodetector with transimpedance amp (Si PIN diode)
- Lock-in detection on the ODMR (optically detected magnetic resonance) signal
- **Sensitivity:** ~1 nT/√Hz bench-top, ~1 pT/√Hz optimized

### Critical Enabling Factor: Magnetic Shielding
All tiers fail without adequate shielding:
- Minimum: mu-metal sheet enclosure (scrap from transformer shop)
- Better: 3-layer nested mu-metal cylinder
- Lab must be away from motors, lifts, and power lines

### Recommended Progression
1. Simulate gradiometer + lock-in chain in Octave
2. Build fluxgate MCG to validate hardware signal processing
3. Move to OPM using a vapor cell + existing laser/optics kit
4. NV-center diamond for genuine quantum sensitivity

## Tier 1 — Software Simulation Detail

### Why Simulate First

The fundamental problem: a human heartbeat produces ~1 pT at 30 cm. Earth's background field is ~50 µT — a ratio of 50 billion to one. Before spending money on hardware, simulation tells you whether your signal processing chain can even theoretically pull the cardiac signal out of that noise floor. If the SNR doesn't work in simulation with ideal sensors, it won't work in hardware.

The simulation validates four things:
1. The dipole model — confirm expected field strength at your sensor distance
2. The gradiometer — confirm Earth field cancellation without killing the cardiac signal
3. The lock-in — confirm it extracts the 1 Hz cardiac component from the noise
4. The SNR — get a number before touching hardware

### Signal Chain Overview

```
[Cardiac dipole] ──┐
[Earth field]    ──┼──► [Sensor 1] ──┐
[1/f noise]      ──┘                 ├──► [Gradiometer] ──► [Lock-in] ──► SNR
                  ──► [Sensor 2] ──┘        (difference)    (1 Hz ref)
```

Sensor 2 is farther from the heart (weaker cardiac signal) but sees the same Earth field. Differencing the two cancels the common-mode Earth field while preserving the near-field cardiac gradient.

### The Physics

**Cardiac dipole field** (on-axis, peak systole):

```
B = (µ0 / 4π) × (2m / r³)

m ≈ 4×10⁻¹¹ A·m²  (heart magnetic moment)
r = 0.30 m
B ≈ 1 pT
```

**Inverse cube law** — why gradiometry works:
- Earth's field source is ~6400 km away → appears uniform across a 20 cm baseline
- Heart is 30 cm away → field drops measurably across 20 cm baseline
- Difference of two sensors: Earth cancels, cardiac gradient survives

**Lock-in detection** — why it recovers signal below the noise floor:
- Multiplying by a reference at exactly f_heart shifts the cardiac signal to DC
- All other frequencies average to zero under the low-pass filter
- SNR improves as √(integration_time × bandwidth)

### Octave Code

Save as `tier1_cardiac_sim.m` and run with `octave tier1_cardiac_sim.m`:

```octave
% Ghost Murmur Tier 1 — Cardiac Magnetometry Signal Chain Simulation
% Octave compatible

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

% Residual cardiac amplitude after differencing
B_grad = B1 - B2;
fprintf('Cardiac gradient signal: %.3f pT\n', B_grad*1e12);
fprintf('Earth field suppression: %.1f dB\n', 20*log10(abs(drift(end)/(max(grad)-min(grad)))));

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
% Use middle third of record to avoid filter edge effects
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
```

### What to Look For in the Output

| Plot | What it shows | What you want |
|------|--------------|---------------|
| Sensor 1 Raw | ~50 µT flat line — Earth dominates completely | Cardiac invisible here — expected |
| Gradiometer | Earth cancelled, pT-scale signal visible | Cardiac waveform shape recognisable |
| Lock-in Amplitude | Recovered cardiac envelope | Stable ~0.6 pT with low ripple |
| PSD | Noise floor vs frequency | Clear spike at 1.1 Hz above 1/f floor |

### Adjusting Parameters

**SNR too low:** Increase `baseline` (wider sensor separation) or reduce `noise_rms`.  
**Cardiac signal disappears after gradiometry:** Sensors are too far apart relative to heart distance — reduce baseline or move closer.  
**1/f noise dominates at 1 Hz:** This is the core hardware challenge. Lock-in time constant `tc` trades latency for noise rejection — increase it.  
**Test with a known source:** Replace `cardiac_wave` with a coil driven at 1 Hz to validate the chain against a real signal before attaching to a person.

## Tier 2 — Classical Proof of Concept Detail

### Why Tier 2 Exists

Tier 1 proved the signal processing works with perfect simulated sensors. Tier 2 forces you to fight real hardware noise — ADC quantisation, I2C timing jitter, thermal drift, mechanical vibration — before spending money on quantum sensors. A fluxgate magnetometer costs ~$5. If your lock-in code can't extract a heartbeat at contact range with a $10 sensor pair, it won't work on a $5000 OPM either.

The fluxgate noise floor (~2–10 nT RMS) is ~1000× worse than an OPM, so you won't detect the cardiac field at range. But at 2–5 cm from the chest the signal is ~100 pT — marginal but detectable with careful gradiometry. The goal is to validate the full chain: hardware → serial → Octave → gradiometer → lock-in → heartbeat.

### Signal Chain

```
[HMC5883L sensor 1] ──┐                          ┌── lock-in (1 Hz)
  (30 mm from chest)   ├──► ESP32/Arduino ──► CSV ┤
[HMC5883L sensor 2] ──┘                          └── plot + SNR
  (200 mm from chest)
```

Both sensors mounted on a rigid non-magnetic rod (wood or PVC). Sensor 1 rests against the chest (left of sternum). Sensor 2 points away. Z-axis of both sensors aligned perpendicular to chest wall.

### Hardware List (~$15 total)

| Part | Notes | ~Cost |
|------|-------|-------|
| 2× HMC5883L module | Pull ADDR pin HIGH on sensor 2 → address 0x1F | $4 |
| ESP32 or Arduino Uno | Any board with I2C | $5 |
| 20 cm wooden dowel or PVC rod | Non-magnetic — no metal screws | $1 |
| Jumper wires | — | $1 |

**Wiring:** Both sensors share SDA/SCL/GND/3.3V. Sensor 2 ADDR pin → 3.3V (sets I2C address to 0x1F). Sensor 1 ADDR pin → GND (0x1E).

### Firmware

Save as `tier2_gradiometer.ino`, flash to ESP32 or Arduino:

```cpp
// Ghost Murmur Tier 2 — Dual HMC5883L Gradiometer Firmware
// Sensor 1: ADDR pin LOW  → I2C 0x1E
// Sensor 2: ADDR pin HIGH → I2C 0x1F

#include <Wire.h>

#define ADDR_S1       0x1E
#define ADDR_S2       0x1F
#define HMC_CONFIG_A  0x00
#define HMC_CONFIG_B  0x01
#define HMC_MODE      0x02
#define HMC_DATA_X_H  0x03
#define SAMPLE_MS     10    // 100 Hz

void hmc_init(uint8_t addr) {
  Wire.beginTransmission(addr);
  Wire.write(HMC_CONFIG_A);
  Wire.write(0x78);  // 8-sample avg, 75 Hz ODR, normal mode
  Wire.endTransmission();

  Wire.beginTransmission(addr);
  Wire.write(HMC_CONFIG_B);
  Wire.write(0x20);  // ±1.3 Gauss range, 1090 LSB/Gauss
  Wire.endTransmission();

  Wire.beginTransmission(addr);
  Wire.write(HMC_MODE);
  Wire.write(0x00);  // continuous measurement
  Wire.endTransmission();
}

void hmc_read(uint8_t addr, int16_t *x, int16_t *y, int16_t *z) {
  Wire.beginTransmission(addr);
  Wire.write(HMC_DATA_X_H);
  Wire.endTransmission();
  Wire.requestFrom(addr, (uint8_t)6);
  *x = (Wire.read() << 8) | Wire.read();
  *z = (Wire.read() << 8) | Wire.read();  // HMC5883L byte order: X, Z, Y
  *y = (Wire.read() << 8) | Wire.read();
}

void setup() {
  Serial.begin(115200);
  Wire.begin();
  delay(100);
  hmc_init(ADDR_S1);
  hmc_init(ADDR_S2);
  delay(100);
  Serial.println("t_ms,s1x,s1y,s1z,s2x,s2y,s2z");
}

void loop() {
  static uint32_t last = 0;
  if (millis() - last < SAMPLE_MS) return;
  last = millis();

  int16_t x1,y1,z1, x2,y2,z2;
  hmc_read(ADDR_S1, &x1, &y1, &z1);
  hmc_read(ADDR_S2, &x2, &y2, &z2);

  Serial.print(millis()); Serial.print(',');
  Serial.print(x1);       Serial.print(',');
  Serial.print(y1);       Serial.print(',');
  Serial.print(z1);       Serial.print(',');
  Serial.print(x2);       Serial.print(',');
  Serial.print(y2);       Serial.print(',');
  Serial.println(z2);
}
```

**Capture to file** (Linux):
```bash
cat /dev/ttyUSB0 > capture.csv   # Ctrl+C after 30 seconds
# or
screen -L -Logfile capture.csv /dev/ttyUSB0 115200
```

### Octave Processing

Save as `tier2_process.m`. Run after capturing `capture.csv`:

```octave
% Ghost Murmur Tier 2 — Fluxgate Gradiometer Post-Processing
% Requires: capture.csv from tier2_gradiometer.ino serial output

%% ── Load and convert ─────────────────────────────────────────────────────────
if ~exist('capture.csv', 'file')
  error('capture.csv not found. Run: cat /dev/ttyUSB0 > capture.csv (30s)');
end

raw  = csvread('capture.csv', 1, 0);   % skip header
t_ms = raw(:,1);
s1   = raw(:,2:4);    % XYZ sensor 1 (LSB)
s2   = raw(:,5:7);    % XYZ sensor 2 (LSB)

% Convert LSB → Tesla: ±1.3G range → 1090 LSB/Gauss, 1G = 100 µT
lsb2T  = 1e-4 / 1090;
s1_T   = s1 * lsb2T;
s2_T   = s2 * lsb2T;

%% ── Resample to uniform 100 Hz grid ─────────────────────────────────────────
fs   = 100;
t    = (t_ms - t_ms(1)) * 1e-3;     % ms → s
t_u  = (0 : 1/fs : t(end))';
s1u  = zeros(length(t_u), 3);
s2u  = zeros(length(t_u), 3);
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
f_heart = 1.1;    % ~66 bpm — adjust if needed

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
fprintf('Sensor 1 DC offset: %.2f µT\n', mean(c1)*1e6);
fprintf('Sensor 2 DC offset: %.2f µT\n', mean(c2)*1e6);
fprintf('Gradiometer residual: %.2f nT RMS\n', rms(grad_hp(idx))*1e9);
fprintf('Lock-in amplitude:   %.2f pT RMS\n', rms(li_amp(idx))*1e12);
fprintf('SNR after lock-in:   %.1f dB\n', SNR_dB);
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
```

### What to Look For

| Output | Good result | Problem |
|--------|-------------|---------|
| Raw Z-axis | Both sensors ~50 µT, near-identical | Large offset difference → sensor gain mismatch, recalibrate |
| Gradiometer | Drops to nT scale — Earth gone | Still µT → sensors not aligned, or axis wrong |
| HP filtered | pT-scale oscillation visible | Flat → no cardiac signal, press sensor closer |
| Lock-in | Stable envelope, SNR > 6 dB | Noisy envelope → increase `tc`, sit still, or hold breath |

### Tips for Getting a Result

- **Sit completely still** during the 30s capture — movement noise is orders of magnitude larger than cardiac
- **Hold the rod firmly against the sternum**, left of centre — this is where MCG is strongest
- **Orient the Z-axis** of both sensors perpendicular to the chest (pointing straight in)
- If SNR is marginal, try **holding your breath** for 10s — breathing introduces ~100 nT motion noise
- The QMC5883L (cheap clone of HMC5883L) has slightly worse noise but same addressing — works fine here

## Emerging Applications
The high sensitivity of these sensors enables capabilities once considered impossible: [9, 10] 

* "Ghost Murmur" Technology: A recently reported CIA tool developed by Lockheed Martin's Skunk Works that reportedly uses quantum magnetometry paired with AI to detect the electromagnetic signature of a human heartbeat from miles away.
* Submarine & Mineral Detection: Quantum sensors can identify the subtle magnetic signatures of submarines from aircraft at distances of several kilometres, far exceeding classical limits. They are also used for geophysical surveys to find underground mineral deposits.
* GPS-Independent Navigation: By matching precise magnetic field readings against high-resolution magnetic maps, platforms can navigate reliably without GPS, which is vital in jammed or underground environments. [1, 2, 3, 11, 12, 13, 14] 

## Limitations & Challenges

* Noise Sensitivity: While extremely sensitive, they are also prone to environmental interference. Advanced AI processing is often required to isolate signals from "noisy" backgrounds.
* Data Processing Time: Real-time detection at long ranges requires significant computational power and time to filter and identify specific magnetic signatures.
* Infrastructure Costs: Systems utilizing SQUIDs or high-precision laser stabilization still face challenges in miniaturization and cost for widespread deployment. [1, 3, 5, 6, 7, 11] 

## Purchaseable Quantum-Adjacent Products
For researchers or industrial users, several portable magnetometers and analyzers with quantum or high-precision features are available: [13, 15, 16, 17, 18] 

[VTSYIQI 3 Axis Fluxgate Magnetometer Weak Magnetic Measurement with Range 0 to 100μT Accuracy 1% Resolution 10nT Measuring XYZ Component Vector](https://www.google.com/search?q=VTSYIQI+3+Axis+Fluxgate+Magnetometer+Weak+Magnetic+Measurement+with+Range+0+to+100%CE%BCT+Accuracy+1%25+Resolution+10nT+Measuring+XYZ+Component+Vector&ibp=oshop&pvorigin=29&prds=catalogid:4914826561615110439,productid:4323940533309118193,imageDocid:9293983906310337438,gpcid:9101454757425936406,pvt:hg,pvo:29,headlineOfferDocid:16817659896579332181)

A high-accuracy (1%) tool for measuring weak magnetic fields, useful for geological prospecting and detecting magnetic field drift in precision instruments.

[TK456PLUS Portable Tesla Meter Magnetic Field Gaussmeter HD Display with High-Accuracy Hall Sensor](https://www.google.com/search?q=TK456PLUS+Portable+Tesla+Meter+Magnetic+Field+Gaussmeter+HD+Display+with+High-Accuracy+Hall+Sensor&ibp=oshop&pvorigin=29&prds=catalogid:8396378852932922565,productid:18269334773182417176,imageDocid:9127394220180119656,gpcid:14902635911929116342,pvt:hg,pvo:29,headlineOfferDocid:10627434744097399250)

Features high-precision Hall sensors for measuring surface magnetic field strength and residual magnetism.

[Quantum Resonance Magnetic Analyzer 10th Generation - Health Testing Hand Contact Quantum Analyzer for Comprehensive Health Analysis](https://www.google.com/search?q=Quantum+Resonance+Magnetic+Analyzer+10th+Generation+-+Health+Testing+Hand+Contact+Quantum+Analyzer+for+Comprehensive+Health+Analysis&ibp=oshop&pvorigin=29&prds=productid:16262913964322007170,imageDocid:17074450453929408586,pvt:hg,pvo:29,headlineOfferDocid:16262913964322007170)

A non-invasive scanner using resonant magnetic analysis for rapid health screening.
Would you like to dive deeper into the operational physics of NV-center diamonds or explore the military implications of "Ghost Murmur" technology?

[1] [https://www.facebook.com](https://www.facebook.com/WIONews/posts/ghost-murmur-heres-how-a-classified-futuristic-tool-no-one-knew-existed-brought-/1309983514574153/)
[2] [https://www.photonics.com](https://www.photonics.com/Articles/Quantum-Magnetometers-are-Crossing-the-Magnetic/a71154)
[3] [https://www.japcc.org](https://www.japcc.org/articles/quantum-technologies-for-air-and-space-part-3-of-3/)
[4] [https://en.wikipedia.org](https://en.wikipedia.org/wiki/Magnetometer#:~:text=Magnetometers%20are%20capable%20of%20detecting%20large%20objects%2C,rarely%20more%20than%202%20metres%20%287%20ft%29.)
[5] [https://caspianpost.com](https://caspianpost.com/iran/ghost-murmur-cia-s-secret-tool-helped-find-airman-downed-in-iran)
[6] [https://www.pnisensor.com](https://www.pnisensor.com/quantum-magnetometry-vs-classical-magnetometry/)
[7] [https://www.skynews.com.au](https://www.skynews.com.au/world-news/global-affairs/the-secret-neverbeforeused-cia-tool-that-helped-find-airman-downed-in-iran-if-your-heart-is-beating-we-will-find-you/news-story/149450a6cc0ecb4cfa619db980d4c6e1)
[8] [https://qant.com](https://qant.com/wp-content/uploads/2023/11/231114-Magnetometer-Brochure.pdf#:~:text=The%20NV%20magnetometer%20from%20Q.%20ANT%20momentarily,or%20by%20heating%20up%20to%20150%20%C2%B0C.)
[9] [https://www.rsinc.com](https://www.rsinc.com/quantum-tech-firm-wins-pentagon-contract-for-gps-alternative.php#:~:text=These%20sensors%20can%20operate%20at%20levels%20of,emitting%20any%20signal%20that%20could%20be%20tracked.)
[10] [https://upcommons.upc.edu](https://upcommons.upc.edu/entities/publication/cce30ecb-530c-493f-9435-21d67af69323#:~:text=Quantum%20sensing%20has%20appeared%20as%20a%20promising,of%20applications%20where%20extreme%20sensitivities%20are%20needed.)
[11] [https://nypost.com](https://nypost.com/2026/04/07/us-news/ghost-murmur-a-never-used-secret-tool-deployed-to-find-lost-airman-in-iran-in-daring-mission/)
[12] [https://www.news.com.au](https://www.news.com.au/technology/innovation/military/will-find-you-secret-new-ghost-murmur-cia-tool-that-helped-find-us-airman-downed-in-iran/news-story/5e030be031b2b167a33c1857f995f381)
[13] [https://www.pib.gov.in](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2143198)
[14] [https://www.northropgrumman.com](https://www.northropgrumman.com/what-we-do/mission-solutions/assured-navigation/small-but-mighty-magnetometers)
[15] [https://emergingtechnologies.fnal.gov](https://emergingtechnologies.fnal.gov/activities/quantum-information-science-and-technology/#:~:text=At%20the%20same%20time%2C%20they%20%28%20Fermilab,quantum%20critical%20detection%20and%20quantum%20information%20processing.)
[16] [https://www.coherentmarketinsights.com](https://www.coherentmarketinsights.com/market-insight/quantum-sensors-market-5403#:~:text=The%20immense%20progress%20in%20miniaturization%20of%20quantum,portable%20and%20deployable%20solutions%20across%20diverse%20industries.)
[17] [https://ec.europa.eu](https://ec.europa.eu/info/funding-tenders/opportunities/portal/screen/how-to-participate/org-details/999999999/project/101080035/program/43108390/details#:~:text=Finally%2C%20the%20Quantum%20Sensing%20Testbed%20will%20benchmark,cases%20for%20quantum%20sensing%20and%20metrology%20devices.)
[18] [https://www.colorado.edu](https://www.colorado.edu/research/qsense/#:~:text=Ultra%2DPrecise%20Sensing%20&%20Measurement%20We%20leverage%20quantum,connecting%20theory%20and%20experiment%20through%20controlled%20simulation.)




# The operational range 
of quantum magnetometry varies drastically based on the target's size and the ambient noise of the environment. While laboratory sensors are usually pressed directly against a subject, military-grade systems are now pushing these boundaries into the tens of kilometres. [1] 

## Range by Target Type

* Submarines: Quantum sensors can detect a submarine's magnetic signature from airborne platforms at distances of several kilometres. In laboratory-controlled tests, metallic targets have been identified up to 10 km away.
* Stealth Drones: Advanced quantum radar/magnetometry systems have demonstrated the ability to track airborne targets at ranges exceeding 350 kilometres, even when the targets use stealth coatings.
* Human Heartbeats:
* Classical/Clinical Range: Typically centimetres to a few inches from the chest.
   * Experimental Long-Range: Some studies suggest detection may be possible at 100 metres in "magnetically quiet" backgrounds, though this currently requires days of signal processing.
   * Classified "Ghost Murmur": Reports indicate this specific technology can pinpoint a human heartbeat from up to 40 miles (approx. 64 km) away in remote, low-clutter environments like deserts. [2, 3, 4, 5, 6, 7, 8, 9, 10] 

## Primary Range Constraints
The effective range is governed by the inverse cube law—as you double the distance from a magnetic source, the signal strength drops by a factor of eight. [11] 

* Environmental Noise: Range is severely limited in cities or industrial areas due to background electrical interference. It is most effective in "quiet" areas like mountains or open oceans.
* Processing Overhead: Long-range detection is not always instantaneous; it often requires significant AI-driven pattern matching and signal averaging to separate the target from the Earth’s own magnetic background.
* Sensor Volume: For sensors like NV-center diamonds, the sensitivity (and thus range) can be improved by increasing the number of centers, though this often comes at the cost of the sensor's physical size. [6, 8, 9, 10, 12] 

Would you like to see a comparison of how quantum sensors stack up against classical MAD (Magnetic Anomaly Detection) systems used in current aircraft?

[1] [https://www.kwan-tek.com](https://www.kwan-tek.com/solutions/quantum-magnetometer/)
[2] [https://www.scientificamerican.com](https://www.scientificamerican.com/article/what-is-the-quantum-ghost-murmur-purportedly-used-in-iran-scientists/)
[3] [https://www.tenetintel.com](https://www.tenetintel.com/intelligence/quantum-sensing-undersea-warfare)
[4] [https://www.japcc.org](https://www.japcc.org/articles/quantum-technologies-for-air-and-space-part-3-of-3/)
[5] [https://www.facebook.com](https://www.facebook.com/ZeeNewsEnglish/posts/the-cias-secret-ghostmurmur-technology-has-made-its-operational-debut-know-how-t/1400441925456602/)
[6] [https://nypost.com](https://nypost.com/2026/04/08/us-news/trump-confirms-cia-ghost-murmur-tool-was-very-important-to-find-airman-in-iran-as-experts-debate-how-it-works/)
[7] [https://www.aol.com](https://www.aol.com/articles/trump-confirms-cia-ghost-murmur-203946325.html#:~:text=%E2%80%9CAt%20100%20meters%2C%20an%20adult%20heartbeat%E2%80%A6%20is,which%20%E2%80%9Cgave%20operators%20a%20secondary%20confirmation%20layer.%E2%80%9D)
[8] [https://www.facebook.com](https://www.facebook.com/News9live/posts/imagine-a-device-that-can-detect-a-human-heartbeat-from-thousands-of-miles-away-/1393481406149933/)
[9] [https://www.ndtv.com](https://www.ndtv.com/world-news/ghost-murmur-the-secret-tool-us-used-to-locate-missing-airman-in-iran-11326814)
[10] [https://sundayguardianlive.com](https://sundayguardianlive.com/trending/us-israel-iran-war-latest-news-does-us-really-has-technology-not-known-to-mankind-what-was-ghost-murmur-cias-secret-tool-used-to-save-us-pilot-in-iran-182330/)
[11] [https://dspace.mit.edu](https://dspace.mit.edu/bitstream/handle/1721.1/159947/coy-lcoy-bs-nse-2025-thesis.pdf)
[12] [https://arxiv.org](https://arxiv.org/html/2401.16090v2)

