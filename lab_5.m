clc; clear; close all;

% Given sequences
x = [1 2 3 4];       % Input sequence
h = [1 2 3 4];        % Impulse response

% Perform convolution
y = conv(x, h);

% Display result
disp('Output sequence y(n) = ');
disp(y);

% Plot results
n1 = 0:length(x)-1;
n2 = 0:length(h)-1;
ny = 0:length(y)-1;

subplot(3,1,1);
stem(n1, x, 'filled');
title('Input Sequence x(n)');
xlabel('n'); ylabel('x(n)'); grid on;

subplot(3,1,2);
stem(n2, h, 'filled');
title('Impulse Response h(n)');
xlabel('n'); ylabel('h(n)'); grid on;

subplot(3,1,3);
stem(ny, y, 'filled');
title('Output Sequence y(n) = x(n) * h(n)');
xlabel('n'); ylabel('y(n)'); grid on;