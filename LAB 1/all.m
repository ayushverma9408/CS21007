clc;
clear;
close all;

%% 1. Addition

t = 0:0.01:2;

x1 = ones(size(t));
x2 = 0.5*cos(2*pi*t);
x3 = cos(4*pi*t);
x4 = (2/3)*cos(6*pi*t);

x = x1+x2+x3+x4;

figure;

subplot(5,1,1);
plot(t,x1);
title('x1(t) = 1');
grid on;

subplot(5,1,2);
plot(t,x2);
title('x2(t) = 0.5cos(2pi t)');
grid on;

subplot(5,1,3);
plot(t,x3);
title('x3(t) = cos(4pi t)');
grid on;

subplot(5,1,4);
plot(t,x4);
title('x4(t) = (2/3)cos(6pi t)');
grid on;

subplot(5,1,5);
plot(t,x);
title('Complete Signal');
grid on;


%% 2 & 3. Amplification and Attenuation

t = 0:0.0001:0.01;

x = 0.5*cos(2*pi*300*t) + ...
    0.3*cos(2*pi*600*t);

amp = 3*x;
att = 0.5*x;

figure;

subplot(3,1,1);
plot(t,x);
title('Original Signal');
grid on;

subplot(3,1,2);
plot(t,amp);
title('Amplified Signal');
grid on;

subplot(3,1,3);
plot(t,att);
title('Attenuated Signal');
grid on;


%% 4. Time Scaling

t = -4:0.01:4;

x = double(abs(t)<=1);
xc = double(abs(2*t)<=1);
xe = double(abs(0.5*t)<=1);

figure;

subplot(3,1,1);
plot(t,x,'LineWidth',2);
title('Original Rectangular Pulse');
grid on;

subplot(3,1,2);
plot(t,xc,'LineWidth',2);
title('Compressed x(2t)');
grid on;

subplot(3,1,3);
plot(t,xe,'LineWidth',2);
title('Expanded x(0.5t)');
grid on;


%% 5. Time Reversal

t = -5:0.01:5;

x = t.^2;
xr = (-t).^2;

figure;

subplot(2,1,1);
plot(t,x,'LineWidth',2);
title('x(t) = t^2');
grid on;

subplot(2,1,2);
plot(t,xr,'LineWidth',2);
title('x(-t)');
grid on;


%% 6. Time Shift

t = -5:0.01:5;

x = t.*(t>=0);

delay = (t-2).*(t>=2);
advance = (t+2).*(t>=-2);

figure;

subplot(3,1,1);
plot(t,x,'LineWidth',2);
title('Original Unit Ramp');
grid on;

subplot(3,1,2);
plot(t,delay,'LineWidth',2);
title('Delayed Ramp r(t-2)');
grid on;

subplot(3,1,3);
plot(t,advance,'LineWidth',2);
title('Advanced Ramp r(t+2)');
grid on;