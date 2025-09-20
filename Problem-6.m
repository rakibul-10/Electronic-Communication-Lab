% 6. Reconstruct an analog signal from FM demodulation technique using MATLAB

clc;             % Clear command window
clear all;       % Remove all variables from workspace
close all;       % Close all open figures

fm = 5;          % Message frequency (Hz)
fc = 100;        % Carrier frequency (Hz)
B  = 10;         % Modulation index

t = 0:0.001:0.1; % Time vector

% --- Message Signal (Original) ---
m = cos(2*pi*fm*t);      % Message (modulating) signal
subplot(4,1,1);
plot(t, m, 'b');
xlabel('Time');
ylabel('Amplitude');
title('Message Signal (m(t))');
grid on;

% --- Carrier Signal ---
c = sin(2*pi*fc*t);      % Carrier signal
subplot(4,1,2);
plot(t, c, 'r');
xlabel('Time');
ylabel('Amplitude');
title('Carrier Signal (c(t))');
grid on;

% --- FM Modulated Signal ---
s = sin(2*pi*fc*t + (B .* sin(2*pi*fm*t)));   % FM signal
subplot(4,1,3);
plot(t, s, 'k');
xlabel('Time');
ylabel('Amplitude');
title('FM Modulated Signal (s(t))');
grid on;

% --- FM Demodulation using Differentiation + Envelope Detection ---
x = diff(s);          % Differentiate the FM signal
y = abs(x);           % Take absolute value (envelope detector)

% Design a Low-pass Butterworth filter
[b,a] = butter(10, 0.056);   % 10th order, cutoff normalized (0–1)

% Filter the signal to remove high-frequency components
s1 = filter(b, a, y);

% --- Plot Reconstructed Message Signal ---
subplot(4,1,4);
plot(s1, 'm');
xlabel('Samples');
ylabel('Amplitude');
title('Demodulated (Reconstructed) Signal');
grid on;
