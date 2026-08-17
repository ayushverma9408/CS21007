clc;
clear;
close all;

t = -4:0.01:4;

% Original rectangular pulse
x = double(abs(t) <= 1);

% Time compression: x(2t)
xc = double(abs(2*t) <= 1);

% Time expansion: x(0.5t)
xe = double(abs(0.5*t) <= 1);

subplot(3,1,1);
plot(t,x,'LineWidth',2);
title('Original Rectangular Pulse x(t)');
xlabel('Time');
ylabel('Amplitude');
grid on;

subplot(3,1,2);
plot(t,xc,'LineWidth',2);
title('Time Compression x(2t)');
xlabel('Time');
ylabel('Amplitude');
grid on;

subplot(3,1,3);
plot(t,xe,'LineWidth',2);
title('Time Expansion x(0.5t)');
xlabel('Time');
ylabel('Amplitude');
grid on;