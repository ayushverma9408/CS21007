clc; close all;
% LAB 5 - PROBLEM 1: Convert text into analog-like and digital signals.
% Chosen text: HELLO. Convert each character to 8-bit ASCII, MSB first.
% Digital: unipolar NRZ (0 -> 0 V, 1 -> +1 V).
% Analog-like: binary FSK (0 -> 2 Hz tone, 1 -> 5 Hz tone).
% The assignment allows convenient signal choices; these are documented.

message = 'HELLO';
ascii_values = double(message);
bit_matrix = dec2bin(ascii_values,8) - '0';
bits = reshape(bit_matrix.',1,[]);

Rb = 1;
Tb = 1/Rb;
fs = 1000;
Ns = round(fs*Tb);
t = (0:length(bits)*Ns-1)/fs;

digital = repelem(bits,Ns);

A = 1;
f0 = 2;
f1 = 5;
analog_like = zeros(size(t));

for k = 1:length(bits)
    idx = (k-1)*Ns + (1:Ns);
    tk = (0:Ns-1)/fs;
    if bits(k) == 0
        fk = f0;
    else
        fk = f1;
    end
    analog_like(idx) = A*cos(2*pi*fk*tk);
end

figure('Name','Lab 5 - Problem 1: Text to Signals');
subplot(3,1,1);
stem(1:length(message),ascii_values,'filled'); grid on;
title(['Original text: ' message ' (ASCII codes)']);
xlabel('Character position'); ylabel('ASCII value');
xticks(1:length(message));
xticklabels(cellstr(message.'));

subplot(3,1,2);
plot(t,analog_like,'LineWidth',1); grid on;
title('Analog-like signal: binary FSK');
xlabel('Time (s)'); ylabel('Amplitude'); ylim([-1.3 1.3]);

subplot(3,1,3);
stairs(0:Tb:length(bits)*Tb,[bits bits(end)],'LineWidth',1.3);
grid on; title('Digital signal: unipolar NRZ');
xlabel('Time (s)'); ylabel('Logic level');
ylim([-0.2 1.2]); xlim([0 length(bits)*Tb]);

fprintf('Text: %s\n',message);
fprintf('ASCII values:\n'); disp(ascii_values);
fprintf('Serialized bits (MSB first):\n'); disp(bits);
fprintf('BFSK mapping: 0 -> %.1f Hz, 1 -> %.1f Hz\n',f0,f1);
