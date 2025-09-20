% 13. Generate a PM (Phase Modulated) Signal using MATLAB

clc;
clear all;
close all;

% --- Define PM Signal Parameters ---
fc = 1000;             % Carrier frequency (Hz)
fs = 10*fc;            % Sampling frequency (Hz), at least 10 times carrier frequency
delta_phi = pi/4;      % Maximum phase deviation (radians)
fm = 100;              % Message signal frequency (Hz)
A = 1;                 % Amplitude of message signal

% --- Generate Time Vector ---
t = 0:1/fs:1;          % Time vector

% --- Generate Message Signal ---
message_signal = A*sin(2*pi*fm*t);   % Message signal (sine wave)

% --- Generate PM Signal ---
kp = delta_phi/max(abs(message_signal));         % Phase sensitivity (modulation index)
pm_signal = cos(2*pi*fc*t + kp*cumsum(message_signal));  % PM signal using integration (cumulative sum)

% --- Plot the Signals ---
subplot(2,1,1);
plot(t, message_signal, 'b');
title('Message Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

subplot(2,1,2);
plot(t, pm_signal, 'r');
title('Phase Modulated (PM) Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
