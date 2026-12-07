//Determine 4pt and 8pt DFT of the sequence x(n)={1,1,1,1} using analytical method, Plot input sequence, frequency response x(k), absolute frequency response, phase response.

clc; clear; close all;

% 1. Input sequence
x = [1, 1, 1, 1];

% --- 4-Point DFT ---
N4 = 4;
X4 = zeros(1, N4);
for k = 0 : N4-1
    for n = 0 : N4-1
        X4(k+1) = X4(k+1) + x(n+1) * exp(-1j * 2 * pi * k * n / N4);
    end
end
X4(abs(X4) < 1e-10) = 0; % Remove tiny floating-point noise for clean phase

% --- 8-Point DFT (Zero-pad x to length 8) ---
N8 = 8;
x8 = [x, zeros(1, N8 - length(x))];
X8 = zeros(1, N8);
for k = 0 : N8-1
    for n = 0 : N8-1
        X8(k+1) = X8(k+1) + x8(n+1) * exp(-1j * 2 * pi * k * n / N8);
    end
end
X8(abs(X8) < 1e-10) = 0; % Remove tiny floating-point noise for clean phase

% Display numerical results
disp('4-Point DFT X4(k):'); disp(X4);
disp('8-Point DFT X8(k):'); disp(X8);

% --- Plotting ---
figure;

% Input sequence (original)
subplot(3, 2, 1);
stem(0:N4-1, x, 'filled');
title('Input Sequence x(n)');
xlabel('n'); ylabel('Amplitude'); grid on;

% Zero-padded input sequence (for 8-point DFT)
subplot(3, 2, 2);
stem(0:N8-1, x8, 'filled');
title('Zero-Padded Sequence x_8(n)');
xlabel('n'); ylabel('Amplitude'); grid on;

% 4-Point Magnitude Response
subplot(3, 2, 3);
stem(0:N4-1, abs(X4), 'filled');
title('4-Point DFT: Magnitude Response');
xlabel('k'); ylabel('|X_4(k)|'); grid on;

% 4-Point Phase Response (in radians)
subplot(3, 2, 4);
stem(0:N4-1, angle(X4), 'filled');
title('4-Point DFT: Phase Response');
xlabel('k'); ylabel('\angle X_4(k) (rad)'); grid on;

% 8-Point Magnitude Response
subplot(3, 2, 5);
stem(0:N8-1, abs(X8), 'filled');
title('8-Point DFT: Magnitude Response');
xlabel('k'); ylabel('|X_8(k)|'); grid on;

% 8-Point Phase Response (in radians)
subplot(3, 2, 6);
stem(0:N8-1, angle(X8), 'filled');
title('8-Point DFT: Phase Response');
xlabel('k'); ylabel('\angle X_8(k) (rad)'); grid on;