% 12. FM Modulation, Noise Addition, Demodulation and Filtering in MATLAB

clc;
clear all;
close all;

% --- Define Message and Carrier Signals ---
fm = 1000;               % Message signal frequency (Hz)
fs = 100000;             % Sampling frequency (Hz)
t = linspace(0, 0.01, 1000); % Time vector
m = sin(2*pi*fm*t);      % Message signal

fc = 10000;              % Carrier frequency (Hz)
c = cos(2*pi*fc*t);      % Carrier signal

% --- FM Modulation ---
delta_f = 5000;                        % Frequency deviation
s = fmmod(m, fc, fs, delta_f);         % FM modulated signal

% --- Add Noise to Modulated Signal ---
snr = 10;                               % Signal-to-noise ratio in dB
s_noise = awgn(s, snr, 'measured');     % Add AWGN noise

% --- FM Demodulation ---
m_demod = fmdemod(s_noise, fc, fs, delta_f); % Demodulate FM signal

% --- Low-Pass Filtering ---
fcut = 2000;                             % Cutoff frequency (Hz)
[b, a] = butter(6, fcut/(fs/2));         % 6th-order Butterworth filter
m_filtered = filter(b, a, m_demod);      % Filter the demodulated signal

% --- Plot Results ---
subplot(5,1,1)
plot(t, m, 'b')
title('Message Signal')
xlabel('Time (s)')
ylabel('Amplitude')
grid on;

subplot(5,1,2)
plot(t, s, 'r')
title('FM Modulated Signal')
xlabel('Time (s)')
ylabel('Amplitude')
grid on;

subplot(5,1,3)
plot(t, s_noise, 'k')
title('FM Modulated Signal with Noise')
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
