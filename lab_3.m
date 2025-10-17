%source code for lab 03
n = -7:7;
delta = (n == 0);
delta_n_plus2 = (n == -2);
delta_n_minus4 = (n == 4);
x = 2*delta_n_plus2 - delta_n_minus4;
stem(n, x, 'filled');
xlabel('n');
ylabel('X(n)');
title('Discrete-Time Sequence: X(n) = 2δ(n+2) − δ(n−4)');
grid on;
axis([-7 7 -2.5 2.5]);