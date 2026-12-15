clc; clear; close all;

x = [2, 1, 2, 1];
h = [1, 0, 1, 0];

N1 = length(x);
N2 = length(h);
N = N1 + N2 - 1;          % Length of output sequence (4 + 4 - 1 = 7)

x_pad = [x, zeros(1, N - N1)];
h_pad = [h, zeros(1, N - N2)];

y = zeros(1, N);

for n = 0 : N-1
    for k = 0 : n
        y(n+1) = y(n+1) + x_pad(k+1) * h_pad(n-k+1);
    end
end

disp('Linear Convolution y(n):');
disp(y);

figure;
subplot(3, 1, 1);
stem(0:N1-1, x, 'filled');
title('Input Sequence x(n)'); xlabel('n'); ylabel('Amplitude'); grid on;

subplot(3, 1, 2);
stem(0:N2-1, h, 'filled');
title('Impulse Response h(n)'); xlabel('n'); ylabel('Amplitude'); grid on;

subplot(3, 1, 3);
stem(0:N-1, y, 'filled');
title('Linear Convolution y(n) (Analytical Method)'); xlabel('n'); ylabel('Amplitude'); grid on;