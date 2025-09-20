% 1. Generate a pulse code modulated signal using MATLAB

clc;            % Clear command window (removes all previous texts)
close all;      % Close all open figure windows
clear all;      % Remove all variables from workspace

f = 2;          % Frequency of the input sine signal (Hz)
fs = 20*f;      % Sampling frequency (must be at least 2* f according to Nyquist)
t = 0:1/fs:1;   % Time vector from 0 to 1 second with step size 1/fs

a = 1.8;        % Amplitude of the sine wave
x = a*sin(2*pi*f*t);  % Generate sine wave signal

% To make the signal non-negative (shifting up by 'a')
x1 = x + a;     

% Plot the shifted signal
plot(t, x1);
title('Shifted Analog Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
