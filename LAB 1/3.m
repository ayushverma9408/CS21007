clc;
clear;
close all;

t = 0:0.0001:0.01;

x = 0.5*cos(2*pi*300*t) + 0.3*cos(2*pi*600*t);

A = 0.5;

y = A*x;

subplot(2,1,1);
plot(t,x);
title('Original Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

subplot(2,1,2);
plot(t,y);
title('Attenuated Signal - Factor = 0.5');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
