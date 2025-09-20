% 9. Generate AM Signals for Different Modulation Indices using MATLAB

clc;
clear all;
close all;

% --- Define Carrier Signal ---
fc = 100;        % Carrier frequency (Hz)
fs = 1000;       % Sampling frequency (Hz)
t = 0:1/fs:1;    % Time vector
Ac = 1;          % Carrier amplitude
c = Ac*sin(2*pi*fc*t);   % Carrier signal

% --- Define Modulating Signal ---
fm = 10;         % Modulating frequency (Hz)
Am = 1;          % Modulating amplitude
m = Am*sin(2*pi*fm*t);   % Modulating signal

% --- Generate AM Signals with Different Modulation Indices ---
beta1 = 0.5;     % Modulation index 0.5
beta2 = 1.0;     % Modulation index 1.0
beta3 = 1.5;     % Modulation index 1.5

s1 = (Ac + beta1*m).*c;  % AM signal with modulation index 0.5
s2 = (Ac + beta2*m).*c;  % AM signal with modulation index 1.0
s3 = (Ac + beta3*m).*c;  % AM signal with modulation index 1.5

% --- Plot Results ---
subplot(5,1,1);
plot(t, c, 'r');
title('Carrier Signal');
xlabel('Time (s)');
ylabel('Amplitude');
ylim([-1.5 1.5]);
grid on;

subplot(5,1,2);
plot(t, m, 'b');
title('Modulating Signal');
xlabel('Time (s)');
ylabel('Amplitude');
ylim([-1.5 1.5]);
grid on;

subplot(5,1,3);
plot(t, s1, 'k');
title(['AM Signal with Modulation Index = ' num2str(beta1)]);
xlabel('Time (s)');
ylabel('Amplitude');
ylim([-1.5 1.5]);
grid on;

subplot(5,1,4);
plot(t, s2, 'm');
title(['AM Signal with Modulation Index = ' num2str(beta2)]);
xlabel('Time (s)');
ylabel('Amplitude');
ylim([-1.5 1.5]);
grid on;

subplot(5,1,5);
plot(t, s3, 'g');
title(['AM Signal with Modulation Index = ' num2str(beta3)]);
xlabel('Time (s)');
ylabel('Amplitude');
ylim([-1.5 1.5]);
grid on;
