% 5. Generate a FM signal using MATLAB

clc;            % Clear command window
close all;      % Close all figures
clear all;      % Remove all variables from workspace

fm = 25;        % Message signal frequency (Hz)
fc = 400;       % Carrier signal frequency (Hz)
B  = 10;        % Modulation index (frequency deviation ratio)

t = 0:0.0001:0.5;   % Time vector

% --- Message Signal ---
m = cos(2*pi*fm*t);     % Message (modulating) signal
subplot(3,1,1);
plot(t, m, 'b');
xlabel('Time');
ylabel('Amplitude');
title('Message Signal (m(t))');
grid on;

% --- Carrier Signal ---
c = cos(2*pi*fc*t);     % Carrier signal
subplot(3,1,2);
plot(t, c, 'r');
xlabel('Time');
ylabel('Amplitude');
title('Carrier Signal (c(t))');
grid on;

% --- Frequency Modulated Signal ---
y = cos(2*pi*fc*t + (B .* sin(2*pi*fm*t)));   % FM equation
subplot(3,1,3);
plot(t, y, 'k');
xlabel('Time');
ylabel('Amplitude');
title(['FM Signal (Modulation Index = ', num2str(B), ')']);
grid on;
