clc;
clear;
close all;

t = -5:0.01:5;

x = t.^2;
xr = (-t).^2;

subplot(2,1,1);
plot(t,x,'LineWidth',2);
title('Original Signal x(t) = t^2');
xlabel('Time');
ylabel('Amplitude');
grid on;

subplot(2,1,2);
plot(t,xr,'LineWidth',2);
title('Time Reversed Signal x(-t)');
xlabel('Time');
ylabel('Amplitude');
grid on;