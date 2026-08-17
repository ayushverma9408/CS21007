clc;
clear;
close all;

t = -5:0.01:5;

% Original unit ramp
x = t .* (t >= 0);

% Delay by 2
delay = (t-2) .* (t >= 2);

% Advance by 2
advance = (t+2) .* (t >= -2);

subplot(3,1,1);
plot(t,x,'LineWidth',2);
title('Original Unit Ramp r(t)');
xlabel('Time');
ylabel('Amplitude');
grid on;

subplot(3,1,2);
plot(t,delay,'LineWidth',2);
title('Delayed Ramp r(t-2)');
xlabel('Time');
ylabel('Amplitude');
grid on;

subplot(3,1,3);
plot(t,advance,'LineWidth',2);
title('Advanced Ramp r(t+2)');
xlabel('Time');
ylabel('Amplitude');
grid on;