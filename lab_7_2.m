clc;
close all;
clear all;
%IDFT of a sequence
Xk=input('Enter X(K)=');
[N,M]=size(Xk);
if M~=1
 Xk=Xk.';
 N=M;
end
xn=zeros(N,1);
k=0:N-1;
for n=0:N-1
xn(n+1)=exp(j*2*pi*k*n/N)*Xk;
end
xn=xn/N;
disp('x(n)=');
disp(xn);
plot(xn);
grid on;
plot(xn);
stem(k,xn);
xlabel('....>n');
ylabel('........>Magnitude');
title('IDEF OF A SEQUENCE');


%Sample input:
%Enter X(K)=3-3j
%Enter X(K)=4

%Sample output:
%x(n)=
   %3.0000 - 3.0000i

%x(n)= 4

