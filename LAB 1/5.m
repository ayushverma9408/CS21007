clc;
clear;
close all;

% LAB 1 - Q5: Time reversal of the assigned signal x(t) = t^2.
% Time reversal is obtained by replacing t with -t.

t = -5:0.01:5;
x = t.^2;          % Original signal x(t)
xr = (-t).^2;      % Time-reversed signal x(-t)

figure('Name','Lab 1 - Time Reversal');

subplot(2,1,1);
plot(t,x,'LineWidth',1.5);
title('Original Signal x(t) = t^2');
xlabel('Time'); ylabel('Amplitude'); grid on;

subplot(2,1,2);
plot(t,xr,'LineWidth',1.5);
title('Time-Reversed Signal x(-t) = (-t)^2');
xlabel('Time'); ylabel('Amplitude'); grid on;

% Observation: t^2 is even, so x(-t) = x(t).
% Identical original and reversed plots are expected.
