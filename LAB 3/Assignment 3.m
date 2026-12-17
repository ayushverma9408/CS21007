clc; close all;
% LAB 3 - ASSIGNMENT 3: Continuous-time convolution with shifted impulses.
% x(t)=t+1 for 0<=t<=1; 2-t for 1<t<=2; 0 otherwise.
% h(t)=delta(t+2)+2*delta(t+1).
% Since x(t)*delta(t-a)=x(t-a), y(t)=x(t+2)+2*x(t+1).

t = -4:0.01:3;

% Original piecewise input x(t).
x = zeros(size(t));
q1 = (t >= 0) & (t <= 1);
q2 = (t > 1) & (t <= 2);
x(q1) = t(q1)+1;
x(q2) = 2-t(q2);

% First shifted copy x(t+2).
x_shift1 = zeros(size(t));
q1 = (t+2 >= 0) & (t+2 <= 1);
q2 = (t+2 > 1) & (t+2 <= 2);
x_shift1(q1) = t(q1)+3;
x_shift1(q2) = -t(q2);

% Second shifted copy 2*x(t+1).
x_shift2 = zeros(size(t));
q1 = (t+1 >= 0) & (t+1 <= 1);
q2 = (t+1 > 1) & (t+1 <= 2);
x_shift2(q1) = 2*(t(q1)+2);
x_shift2(q2) = 2*(1-t(q2));

y = x_shift1 + x_shift2;
impulse_times = [-2 -1];
impulse_weights = [1 2];

figure('Name','Lab 3 - Assignment 3: Continuous Convolution');
subplot(2,2,1); plot(t,x,'LineWidth',1.3); grid on; title('Input x(t)'); xlabel('Time (s)'); ylabel('Amplitude');
subplot(2,2,2); stem(impulse_times,impulse_weights,'filled'); grid on;
title('h(t)=delta(t+2)+2delta(t+1)'); xlabel('Time (s)'); ylabel('Impulse weight');
subplot(2,2,3); plot(t,x_shift1,'LineWidth',1.3); hold on; plot(t,x_shift2,'--','LineWidth',1.3); hold off; grid on;
title('Shifted terms'); xlabel('Time (s)'); ylabel('Amplitude'); legend('x(t+2)','2x(t+1)');
subplot(2,2,4); plot(t,y,'LineWidth',1.4); grid on; title('Output y(t)=x(t)*h(t)'); xlabel('Time (s)'); ylabel('Amplitude');

% A Dirac delta is an ideal impulse, not a finite-height ordinary signal.
% The stem plot indicates impulse locations and weights schematically.
