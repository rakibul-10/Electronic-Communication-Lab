% 4. Reconstruct an analog signal from AM demodulation technique using MATLAB

clc;            % Clear command window
close all;      % Close all open figures
clear all;      % Clear workspace variables

m = 1;          % Modulation index
Am = 6;         % Amplitude of modulating signal
fa = 40000;     % Frequency of modulating signal
Ta = 1/fa;      % Time period of modulating signal
t = 0:Ta/999:6*Ta;   % Time vector (high resolution)

% --- Modulating Signal ---
ym = Am*sin(2*pi*fa*t);   % Message signal
subplot(3,1,1);
plot(t, ym, 'b');
title('Modulating Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

% --- Carrier Signal ---
Ac = Am/m;          % Carrier amplitude based on modulation index
fc = fa*10;         % Carrier frequency (10 times fa)
Tc = 1/fc;          % Carrier time period
yc = Ac*sin(2*pi*fc*t);   % Carrier wave
subplot(3,1,2);
plot(t, yc, 'r');
title('Carrier Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

% --- AM Signal (Standard equation) ---
y = Ac + (1+m*sin(2*pi*fa*t)).*sin(2*pi*fc*t);   % AM signal
subplot(3,1,3);
plot(t, y, 'k');
title('Amplitude Modulated (AM) Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

% -------- AM Demodulation (Synchronous Detection) --------
d = y .* yc;     % Multiply received AM signal with carrier (coherent demodulation)

% Apply Low-Pass Filter (approximation using exponential function)
d1 = conv(d, exp(-t/0.000795));   % Filtering to remove high-frequency terms

% Plot demodulated signal (after envelope detection / filtering)
figure;
plot(d1, 'm');
title('Demodulated Signal (Reconstructed Message)');
xlabel('Samples');
ylabel('Amplitude');
grid on;
