clc; clear; close all;

% 1. Input sequences
x = [2, 1, 2, 1];
h = [1, 0, 1, 0];

N1 = length(x);
N2 = length(h);
N = N1 + N2 - 1;        

x_pad = [x, zeros(1, N - N1)];
h_pad = [h, zeros(1, N - N2)];

y = zeros(1, N);

for n = 0 : N-1
    y(n+1) = sum(x_pad(1:n+1) .* h_pad(n+1:-1:1));
end

disp('Linear Convolution y(n):');
disp(y);

stem(0:N-1, y, 'filled');
title('Linear Convolution y(n)');
xlabel('n'); ylabel('Amplitude'); grid on;