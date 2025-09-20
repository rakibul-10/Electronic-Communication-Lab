% 3. Generate an AM signal for three different modulation index using MATLAB

clc;            % Clear command window
close all;      % Close all figures
clear all;      % Clear all variables from workspace

m = 1;          % Modulation index (ratio of Am/Ac)
Am = 5;         % Amplitude of modulating signal
fa = 2000;      % Frequency of modulating signal
Ta = 1/fa;      % Time period of modulating signal
t = 0:Ta/999:6*Ta;  % Time vector (high resolution for smooth plotting)

% --- Modulating Signal (Message Signal) ---
ym = Am*sin(2*pi*fa*t);    % Modulating sine wave
subplot(3,1,1);
plot(t, ym, 'b');
title('Modulating Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

% --- Carrier Signal ---
Ac = Am/m;        % Carrier amplitude (chosen based on modulation index)
fc = fa*10;       % Carrier frequency (10 times modulating frequency)
Tc = 1/fc;        % Time period of carrier
Yc = Ac*sin(2*pi*fc*t);   % Carrier signal
subplot(3,1,2);
plot(t, Yc, 'r');
title('Carrier Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

% --- AM Signal (for given modulation index m) ---
y_am = (Ac + ym).*sin(2*pi*fc*t);   % Standard AM equation
subplot(3,1,3);
plot(t, y_am, 'k');
title(['AM Signal (Modulation Index = ', num2str(m), ')']);
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
