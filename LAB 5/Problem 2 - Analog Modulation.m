clc; close all;
% LAB 5 - PROBLEM 2: Amplitude, frequency and phase modulation.
% m(t)=Am*cos(2*pi*fm*t), carrier=Ac*cos(2*pi*fc*t)
% AM: sAM=Ac*(1+mu*m_normalized)*cos(2*pi*fc*t)
% FM: sFM=Ac*cos(2*pi*fc*t + beta*sin(2*pi*fm*t))
% PM: sPM=Ac*cos(2*pi*fc*t + kp*m_normalized)

Ac = 1;
Am = 1;
fm = 2;
fc = 20;
mu = 0.7;
beta = 3;
kp = pi/2;
fs = 2000;
t = 0:1/fs:1.5;

m = Am*cos(2*pi*fm*t);
carrier = Ac*cos(2*pi*fc*t);
mn = m/Am;

sAM = Ac*(1 + mu*mn).*cos(2*pi*fc*t);
sFM = Ac*cos(2*pi*fc*t + beta*sin(2*pi*fm*t));
sPM = Ac*cos(2*pi*fc*t + kp*mn);

figure('Name','Lab 5 - Problem 2: Analog Modulation');
subplot(5,1,1);
plot(t,m,'LineWidth',1.2); grid on;
title('Message signal m(t)'); xlabel('Time (s)'); ylabel('Amplitude');

subplot(5,1,2);
plot(t,carrier,'LineWidth',1); grid on;
title('Unmodulated carrier'); xlabel('Time (s)'); ylabel('Amplitude');

subplot(5,1,3);
plot(t,sAM,'LineWidth',1); hold on;
plot(t,Ac*(1+mu*mn),'r--','LineWidth',1);
plot(t,-Ac*(1+mu*mn),'r--','LineWidth',1); hold off; grid on;
title('Amplitude Modulation (AM)'); xlabel('Time (s)'); ylabel('Amplitude');
legend('AM signal','Upper envelope','Lower envelope');

subplot(5,1,4);
plot(t,sFM,'LineWidth',1); grid on;
title('Frequency Modulation (FM)'); xlabel('Time (s)'); ylabel('Amplitude');

subplot(5,1,5);
plot(t,sPM,'LineWidth',1); grid on;
title('Phase Modulation (PM)'); xlabel('Time (s)'); ylabel('Amplitude');

fprintf('AM modulation index mu = %.2f (%.0f%%)\n',mu,100*mu);
fprintf('FM modulation index beta = %.2f\n',beta);
fprintf('PM phase sensitivity kp = %.2f radians\n',kp);
