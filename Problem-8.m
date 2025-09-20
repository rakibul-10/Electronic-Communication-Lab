% 8. Reconstruct an Analog Signal from a PCM Signal using MATLAB

% --- Define the PCM Signal to be Decoded ---
code = [2 4 6 8 10 12 14 16 18 20];   % PCM code values (example data)

% --- Define the PCM Parameters ---
fs   = 100;   % Sampling frequency
bits = 4;     % Number of bits per sample
Vmax = 5;     % Maximum voltage level

% --- PCM Decoding ---
xmax = Vmax;                         % Maximum amplitude of the analog signal
step = 2*xmax/(2^bits);              % Step size for decoding
xq   = (code*step) - xmax;           % Decoded quantized signal (reconstructed samples)

% --- Interpolation (to get continuous analog signal) ---
t = linspace(0, 1, length(xq));                          % Time vector for samples
x = interp1(t, xq, linspace(0, 1, fs), 'linear');        % Linear interpolation to reconstruct signal

% --- Plot Results ---
subplot(2,1,1);
stem(code, 'filled');
title('PCM Signal (Code Values)');
xlabel('Sample Number');
ylabel('Code Value');
grid on;

subplot(2,1,2);
plot(linspace(0, 1, fs), x, 'b');
title('Reconstructed Analog Signal from PCM');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
