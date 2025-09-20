% 2. Reconstruct an analog signal from a pulse code modulated signal using MATLAB

clc;            % Clear command window (removes all previous texts)
close all;      % Close all open figure windows
clear all;      % Remove all variables from workspace

f = 2;          % Frequency of input sine wave (Hz)
fs = 20*f;      % Sampling frequency (according to Nyquist > 2*f)
t = 0:1/fs:1;   % Time vector (from 0 to 1 sec with step 1/fs)

a = 1.8;        % Amplitude of sine wave
x = a*sin(2*pi*f*t);   % Original sine wave signal

% Shift the signal upwards to make it non-negative
x1 = x + a;     
%plot(t,x1);    % Uncomment to see the shifted signal

% --- Quantization process ---
q_op = round(x1);           % Quantized signal (rounded to nearest integer)

% --- Encoding process ---
enco = de2bi(q_op,'left-msb');   % Convert quantized values to binary (PCM encoding)
%plot(t,q_op);                  % Plot quantized values
%plot(t,enco);                  % Plot encoded binary stream

% --- Decoding process ---
deco = bi2de(enco,'left-msb');   % Convert binary back to decimal (PCM decoding)
%plot(t,deco);                  % Plot decoded signal

% --- Reconstruction of signal ---
xr = deco - a;    % Shift down to reconstruct original signal

% --- Plot Original vs Reconstructed Signal ---
plot(t, x, 'r-', t, xr, 'k+-');
xlabel('Time (s)');
ylabel('Amplitude');
legend('Original Signal','Reconstructed Signal');
title('PCM Encoding and Reconstruction of Analog Signal');
grid on;
