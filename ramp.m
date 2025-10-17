n0 = 0;
n1 = -5;
n2 = 10;
[x,n] = rampfunction(n0,n1,n2);
stem(n,x);
grid on;
title('Ramp Sequence r[n]');
xlabel('n');
ylabel('x[n]');