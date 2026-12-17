clc; close all;
% LAB 2 - ASSIGNMENT 2: Discrete-time linear convolution.
% x[n]=1 for 3<=n<=8, zero otherwise.
% h[n]=1 for 4<=n<=15, zero otherwise.

nx = 3:8;
x = ones(size(nx));
nh = 4:15;
h = ones(size(nh));

y = conv(x,h);
ny = (nx(1)+nh(1)):(nx(end)+nh(end));

figure('Name','Lab 2 - Assignment 2: Discrete Convolution');
subplot(3,1,1); stem(nx,x,'filled'); grid on; title('Input x[n]'); xlabel('n'); ylabel('x[n]');
subplot(3,1,2); stem(nh,h,'filled'); grid on; title('Impulse response h[n]'); xlabel('n'); ylabel('h[n]');
subplot(3,1,3); stem(ny,y,'filled'); grid on; title('Output y[n]=x[n]*h[n]'); xlabel('n'); ylabel('y[n]');

disp('Output indices:'); disp(ny);
disp('Convolution samples:'); disp(y);
% Output index range is 7 through 23; there are 6+12-1=17 samples.
