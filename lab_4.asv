clear; clc; close all;
n = -5:5;                        
x1 = [0 0 1 2 3 4 5 3 2 1 0];    
x2 = [0 0 2 2 2 2 2 2 2 0 0];    

% 1) Addition
[y_add, n_add] = add_signals(x1, n, x2, n);

% 2) Folding (time reversal) of x1
[y_fold, n_fold] = fold_signal(x1, n);

% 3) Shifting x1 by k (right shift k>0)
k = 2;  % delay by 2
[y_shift, n_shift] = shift_signal(x1, n, k);

% PLOTTING
figure('Name','Signal Operations','NumberTitle','off','Position',[200 200 800 700]);

subplot(3,1,1);
stem(n_add, y_add, 'filled'); grid on;
title('Signal Addition: y(n)=x_1(n)+x_2(n)');
xlabel('n'); ylabel('Amplitude');

subplot(3,1,2);
stem(n_fold, y_fold, 'filled'); grid on;
title('Folding: y(n)=x(-n) of x_1(n)');
xlabel('n'); ylabel('Amplitude');

subplot(3,1,3);
stem(n_shift, y_shift, 'filled'); grid on;
title(['Shifting: y(n)=x_1(n - ' num2str(k) ')  (k = ' num2str(k) ')']);
xlabel('n'); ylabel('Amplitude');

% Print vectors to command window for quick check
disp('n ='); disp(n);
disp('x1 ='); disp(x1);
disp('x2 ='); disp(x2);
disp('y_add = x1 + x2 ='); disp(y_add);
disp('y_fold = x1 folded (x(-n)) ='); disp(y_fold);
disp(['y_shift = x1 shifted by k = ' num2str(k) ' :']); disp(y_shift);

function [y, n_out] = add_signals(x1, n1, x2, n2)
    n_out = min(min(n1),min(n2)) : max(max(n1),max(n2));
    y1 = zeros(size(n_out)); y2 = zeros(size(n_out));
    offset = n_out(1);
    for i=1:length(n1)
        idx = n1(i) - offset + 1;
        y1(idx) = x1(i);
    end
    for i=1:length(n2)
        idx = n2(i) - offset + 1;
        y2(idx) = x2(i);
    end
    y = y1 + y2;
end

function [y, n_out] = fold_signal(x, n)
    n_out = n;
    y = zeros(size(n_out));
    for i = 1:length(n_out)
        target = -n_out(i);  
        j = find(n == target, 1);
        if ~isempty(j)
            y(i) = x(j);
        else
            y(i) = 0;
        end
    end
end

function [y, n_out] = shift_signal(x, n, k)
    n_out = n;
    y = zeros(size(n_out));
    for i = 1:length(n_out)
        target = n_out(i) - k;  
        j = find(n == target, 1);
        if ~isempty(j)
            y(i) = x(j);
        else
            y(i) = 0;
        end
    end
end
