clc; close all;
% LAB 3 - ASSIGNMENT 4: Discrete-time filter difference equations.
% x[n]=cos(20*pi*n/256)+cos(200*pi*n/256), 0<=n<=299.
% System 1: y1[n]=0.5x[n]+0.27x[n-1]+0.77x[n-2].
% System 2: y2[n]=0.45x[n]+0.5x[n-1]+0.45x[n-2]
%                 +0.53y2[n-1]-0.46y2[n-2].
% Initial rest: all unavailable past samples are zero.

n = 0:299;
x = cos(20*pi*n/256) + cos(200*pi*n/256);
N = length(n);
y1 = zeros(1,N);
y2 = zeros(1,N);

% System 1: FIR equation (depends only on input samples).
for k = 1:N
    x0 = x(k); x1 = 0; x2 = 0;
    if k > 1, x1 = x(k-1); end
    if k > 2, x2 = x(k-2); end
    y1(k) = 0.5*x0 + 0.27*x1 + 0.77*x2;
end

% System 2: recursive IIR equation (also depends on past outputs).
for k = 1:N
    x0 = x(k); x1 = 0; x2 = 0; ym1 = 0; ym2 = 0;
    if k > 1
        x1 = x(k-1);
        ym1 = y2(k-1);
    end
    if k > 2
        x2 = x(k-2);
        ym2 = y2(k-2);
    end
    y2(k) = 0.45*x0 + 0.5*x1 + 0.45*x2 + 0.53*ym1 - 0.46*ym2;
end

figure('Name','Lab 3 - Assignment 4: Difference Equation Systems');
subplot(3,1,1); stem(n,x,'Marker','none'); grid on; title('Input x[n]'); xlabel('n'); ylabel('Amplitude');
subplot(3,1,2); stem(n,y1,'Marker','none'); grid on; title('System 1 output: FIR'); xlabel('n'); ylabel('y_1[n]');
subplot(3,1,3); stem(n,y2,'Marker','none'); grid on; title('System 2 output: recursive IIR'); xlabel('n'); ylabel('y_2[n]');

% System 1 uses present/past inputs only.
% System 2 uses present/past inputs and previous outputs.
