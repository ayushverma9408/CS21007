clc; close all;
% LAB 2 - ASSIGNMENT 1: Continuous-time LTI property checks.
% The sheet omits the system equation and exact frequencies. The following
% illustrative choices make the simulation reproducible:
% x1(t)=cos(2*pi*1*t), x2(t)=cos(2*pi*5*t), h(t)=exp(-2t)u(t).
% Replace these assumptions if your instructor supplies specific values.

dt = 0.01;
t = -2:dt:5;
th = 0:dt:5;
x1 = cos(2*pi*1*t);       % Low-frequency cosine
x2 = cos(2*pi*5*t);       % High-frequency cosine
x3 = x1 + x2;
h = exp(-2*th);           % Causal impulse response

% Approximate continuous convolution using sum*dt.
y1 = conv(x1,h)*dt;
y2 = conv(x2,h)*dt;
y3 = conv(x3,h)*dt;
ty = t(1) + th(1) + (0:length(y1)-1)*dt;

% Linearity check: T{x1+x2} = T{x1}+T{x2}.
y_sum = y1 + y2;
linearity_error = max(abs(y3-y_sum));

% Time-invariance check with a 0.5-second delay.
t0 = 0.5;
x1_delayed = interp1(t,x1,t-t0,'linear',0);
y_delayed_input = conv(x1_delayed,h)*dt;
y_delayed_output = interp1(ty,y1,ty-t0,'linear',0);
valid = (ty >= -1) & (ty <= 3); % Avoid finite-window edge effects
time_invariance_error = max(abs(y_delayed_input(valid)-y_delayed_output(valid)));

fprintf('Linearity maximum absolute error: %.6g\n',linearity_error);
fprintf('Time-invariance maximum absolute error: %.6g\n',time_invariance_error);
fprintf('Small errors arise from sampling, interpolation and finite-window effects.\n');

figure('Name','Lab 2 - Assignment 1: LTI System');
subplot(3,2,1); plot(t,x1); grid on; title('Low-frequency input x_1(t)'); xlabel('Time (s)'); ylabel('Amplitude');
subplot(3,2,2); plot(t,x2); grid on; title('High-frequency input x_2(t)'); xlabel('Time (s)'); ylabel('Amplitude');
subplot(3,2,3); plot(th,h); grid on; title('Impulse response h(t)=e^{-2t}u(t)'); xlabel('Time (s)'); ylabel('Amplitude');
subplot(3,2,4);
plot(ty,y3,'b'); hold on; plot(ty,y_sum,'r--'); hold off; grid on;
title('Linearity check'); xlabel('Time (s)'); ylabel('Output');
legend('T{x_1+x_2}','T{x_1}+T{x_2}','Location','best');
subplot(3,2,5);
plot(ty,y_delayed_input,'b'); hold on; plot(ty,y_delayed_output,'r--'); hold off; grid on;
title('Time-invariance check'); xlabel('Time (s)'); ylabel('Output');
legend('T{x_1(t-t_0)}','y_1(t-t_0)','Location','best');
subplot(3,2,6); plot(ty,y3); grid on; title('Output for x_3(t)=x_1(t)+x_2(t)'); xlabel('Time (s)'); ylabel('y_3(t)');

% Expected: the curves in both property checks overlap closely.
