clc;
clear;
close all;

t = 0:0.01:2;

x1 = ones(size(t));
x2 = 0.5*cos(2*pi*t);
x3 = cos(4*pi*t);
x4 = (2/3)*cos(6*pi*t);

x = x1 + x2 + x3 + x4;

subplot(5,1,1);
plot(t,x1);
title('x_1(t) = 1');
xlabel('Time');
ylabel('Amplitude');
grid on;

subplot(5,1,2);
plot(t,x2);
title('x_2(t) = 0.5cos(2\pi t)');
xlabel('Time');
ylabel('Amplitude');
grid on;

subplot(5,1,3);
plot(t,x3);
title('x_3(t) = cos(4\pi t)');
xlabel('Time');
ylabel('Amplitude');
grid on;

subplot(5,1,4);
plot(t,x4);
title('x_4(t) = (2/3)cos(6\pi t)');
xlabel('Time');
ylabel('Amplitude');
grid on;

subplot(5,1,5);
plot(t,x);
title('Complete Signal x(t)');
xlabel('Time');
ylabel('Amplitude');
grid on;