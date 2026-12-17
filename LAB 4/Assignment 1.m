clc; close all;
% LAB 4 - ASSIGNMENT 1: Fourier series of a periodic rectangular pulse.
% x(t) = sum_{k=-inf}^{inf} 1{|t-2k| <= 1/2}.
% Period T=2, fundamental angular frequency w0=pi rad/s, duty cycle=50%.
%
% Trigonometric Fourier series:
% x(t)=1/2 + sum_{n=1}^inf [2*sin(n*pi/2)/(n*pi)]cos(n*pi*t)
%      =1/2+(2/pi)[cos(pi*t)-cos(3*pi*t)/3+cos(5*pi*t)/5-...]
%
% The assignment's pulse is centered at each even integer.

T = 2;
w0 = 2*pi/T;
N = 25;                         % Number of harmonics in final approximation
t = -4:0.001:4;

% Map time to the interval [-T/2,T/2) around each pulse center.
tau = mod(t + T/2,T) - T/2;
x = double(abs(tau) <= 0.5);

% Fourier-series partial sums with different harmonic counts.
harmonic_counts = [1 3 9 N];
x_fs = zeros(length(harmonic_counts),length(t));
for q = 1:length(harmonic_counts)
    xn = 0.5*ones(size(t));     % DC component a0/2
    for n = 1:harmonic_counts(q)
        an = 2*sin(n*pi/2)/(n*pi);
        xn = xn + an*cos(n*w0*t);
    end
    x_fs(q,:) = xn;
end

figure('Name','Lab 4 - Assignment 1: Fourier Series');
subplot(3,1,1);
plot(t,x,'k','LineWidth',1.4); grid on;
title('Original periodic rectangular pulse train');
xlabel('Time (s)'); ylabel('x(t)'); ylim([-0.2 1.2]);

subplot(3,1,2);
plot(t,x_fs(1,:),'LineWidth',1.1); hold on;
plot(t,x_fs(2,:),'LineWidth',1.1);
plot(t,x_fs(3,:),'LineWidth',1.1);
plot(t,x_fs(4,:),'LineWidth',1.3); hold off; grid on;
title('Fourier-series partial sums');
xlabel('Time (s)'); ylabel('Approximation');
legend('1 harmonic','3 harmonics','9 harmonics', ...
       [num2str(N) ' harmonics'],'Location','best');

subplot(3,1,3);
plot(t,x,'k','LineWidth',1.4); hold on;
plot(t,x_fs(end,:),'r','LineWidth',1.2); hold off; grid on;
title(['Original signal and Fourier approximation (N = ' num2str(N) ')']);
xlabel('Time (s)'); ylabel('Amplitude');
legend('Original pulse','Fourier series','Location','best');
ylim([-0.25 1.25]);

% At jumps, the series converges to the midpoint of the side limits (0.5).
% Ripples near jumps are the Gibbs phenomenon.
