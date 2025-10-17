n0 = 3;
n1 = 1;
n2 = 20;
n = [n1:n2];
x = [(n-n0)>=0];
stem(n,x);
xlabel('n');
ylabel('Amplitude');
title('Unit Step Sequence');