% 7. Generate and Reconstruct an Analog Signal using PCM Technique in MATLAB

% --- Define the Analog Signal to be Modulated ---
t = linspace(0, 1, 1000);     % Time vector (1 second, 1000 samples)
f = 10;                       % Frequency of analog signal
x = sin(2*pi*f*t);            % Analog signal (sine wave)

% --- Define PCM Parameters ---
fs = 100;     % Sampling frequency
bits = 8;     % Number of bits per sample
Vmax = 5;     % Maximum voltage level

% --- Quantization Process ---
Q = 2*Vmax/(2^bits);   % Quantization step size
xq = round(x/Q)*Q;     % Quantized signal

% --- PCM Encoding ---
xmax = max(abs(xq));             % Maximum amplitude of quantized signal
step = 2*xmax/(2^bits);          % Step size for encoding
code = (xq + xmax)/step;         % PCM encoded signal

% --- PCM Decoding ---
xq_decoded = (code*step) - xmax; % Reconstructed (decoded) signal

% --- Plot Results ---
subplot(3,1,1);
plot(t, x, 'b');
title('Analog Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

subplot(3,1,2);
plot(t, xq, 'r');
title('Quantized Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

subplot(3,1,3);
stem(code, 'k');
title('PCM Encoded Signal');
xlabel('Sample Number');
ylabel('Code Value');
grid on;
