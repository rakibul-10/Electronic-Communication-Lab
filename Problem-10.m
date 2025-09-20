% 10. AM Modulation, Noise Addition, Demodulation and Filtering in MATLAB

clc;
clear all;
close all;

% --- Define Message Signal ---
fm = 1000;                       % Message signal frequency (Hz)
fs = 10000;                       % Sampling frequency (Hz)
t = linspace(0, 0.02, 10000);     % Time vector
m = sin(2*pi*fm*t);               % Message signal

% --- Define Carrier Signal ---
fc = 10000;                       % Carrier frequency (Hz)
c = cos(2*pi*fc*t);               % Carrier signal

% --- AM Modulation ---
s = m .* c;                        % Modulated signal (DSB-SC)

% --- Add Noise to Modulated Signal ---
snr = 10;                          % Signal-to-noise ratio in dB
s_noise = awgn(s, snr, 'measured'); % Add AWGN noise

% --- Demodulation ---
m_demod = s_noise .* c;            % Coherent detection (multiply by carrier)

% --- Low-Pass Filtering ---
fcut = 2000;                        % Cutoff frequency for filter (Hz)
[b,a] = butter(6, fcut/(fs/2));     % 6th-order Butterworth filter
m_filtered = filtfilt(b, a, m_demod); % Filter demodulated signal

% --- Plot Results ---
subplot(5,1,1)
plot(t, m, 'b')
title('Message Signal')
xlabel('Time (s)')
ylabel('Amplitude')
grid on;

subplot(5,1,2)
plot(t, s, 'r')
title('Modulated Signal (AM)')
xlabel('Time (s)')
ylabel('Amplitude')
grid on;

subplot(5,1,3)
plot(t, s_noise, 'k')
title('Modulated Signal with Noise')
xlabel('Time (s)')
ylabel('Amplitude')
grid on;

subplot(5,1,4)
plot(t, m_demod, 'm')
title('Demodulated Signal (Before Filtering)')
xlabel('Time (s)')
ylabel('Amplitude')
grid on;

subplot(5,1,5)
plot(t, m_filtered, 'g')
title('Filtered Demodulated Signal')
xlabel('Time (s)')
ylabel('Amplitude')
grid on;
