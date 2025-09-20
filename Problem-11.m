% 11. Generate an FM Signal using MATLAB

clc;
clear all;
close all;

% --- Define FM Signal Parameters ---
fc = 1000;       % Carrier frequency (Hz)
fs = 10*fc;      % Sampling frequency (Hz), at least 10 times carrier frequency
delta_f = 100;   % Maximum frequency deviation (Hz)
fm = 100;        % Message signal frequency (Hz)
A = 1;           % Amplitude of message signal

% --- Generate Time Vector ---
t = 0:1/fs:1;    % Time vector

% --- Generate Message Signal ---
message_signal = A*sin(2*pi*fm*t);   % Message signal (sine wave)

% --- Generate FM Signal ---
kf = delta_f/max(abs(message_signal));             % Frequency sensitivity (modulation index)
fm_signal = cos(2*pi*fc*t + 2*pi*kf*cumsum(message_signal)); % FM signal using integration (cumsum)

% --- Plot the Signals ---
subplot(2,1,1);
plot(t, message_signal, 'b');
title('Message Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

subplot(2,1,2);
plot(t, fm_signal, 'r');
title('Frequency Modulated (FM) Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
