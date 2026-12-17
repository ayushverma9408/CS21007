clc; close all;
% LAB 4 - ASSIGNMENT 2: Fourier transform of a decaying exponential.
% x(t)=exp(-a*t)u(t), a>0
% X(jw)=integral_0^inf exp(-(a+jw)t)dt = 1/(a+jw)
% Magnitude = 1/sqrt(a^2+w^2); phase = -atan(w/a).
%
% The sheet does not specify a numerical a. Use a=1 as an example.

a = 1;                          % Must be strictly positive
if a <= 0
    error('Parameter a must be greater than zero.');
end

w = linspace(-20,20,4001);      % Angular frequency, rad/s
t = 0:0.001:5;
x = exp(-a*t);                  % Unit step equals 1 for t >= 0

X = 1./(a + 1j*w);
magnitude = abs(X);
phase = angle(X);               % Principal phase in radians

figure('Name','Lab 4 - Assignment 2: Fourier Transform');
subplot(3,1,1);
plot(t,x,'LineWidth',1.4); grid on;
title(['Input x(t) = e^{-at}u(t), a = ' num2str(a)]);
xlabel('Time (s)'); ylabel('x(t)');

subplot(3,1,2);
plot(w,magnitude,'LineWidth',1.4); grid on;
title('Magnitude spectrum |X(j\omega)|');
xlabel('Angular frequency \omega (rad/s)'); ylabel('Magnitude');

subplot(3,1,3);
plot(w,phase,'LineWidth',1.4); grid on;
title('Phase spectrum angle X(j\omega)');
xlabel('Angular frequency \omega (rad/s)'); ylabel('Phase (rad)');

% Magnitude is even and peaks at 1/a for w=0.
% Phase is odd, equals zero at w=0, and tends to +/-pi/2 at large |w|.
