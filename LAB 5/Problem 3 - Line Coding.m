clc; close all;
% LAB 5 - PROBLEM 3: Line coding for the given data.
% Data: 0110001110000111011
% Conventions:
% Unipolar NRZ:       1 -> +A, 0 -> 0
% Bipolar AMI:        1 -> alternating +A/-A, 0 -> 0
% NRZ-L:              1 -> +A, 0 -> -A
% NRZ-I:              transition at bit start for 1; none for 0
% Manchester:         1 -> low-to-high, 0 -> high-to-low
% Differential Man.:  mid-bit transition always; start transition for 0
% Pseudoternary:      0 -> alternating +A/-A, 1 -> 0
% Initial NRZ-I and Differential Manchester line level is -A.
% First nonzero AMI/pseudoternary pulse is +A.

data = '0110001110000111011';
bits = data - '0';
N = length(bits);
A = 1;
bit_time = 1;

unipolar = A*bits;

ami = zeros(1,N);
last_mark = -A;
for k = 1:N
    if bits(k) == 1
        last_mark = -last_mark;
        ami(k) = last_mark;
    end
end

nrz_l = A*(2*bits-1);

nrz_i = zeros(1,N);
level = -A;
for k = 1:N
    if bits(k) == 1
        level = -level;
    end
    nrz_i(k) = level;
end

manchester = zeros(1,2*N);
diff_manchester = zeros(1,2*N);
level = -A;
for k = 1:N
    if bits(k) == 1
        manchester(2*k-1:2*k) = [-A A];
    else
        manchester(2*k-1:2*k) = [A -A];
    end

    if bits(k) == 0
        level = -level;
    end
    diff_manchester(2*k-1) = level;
    level = -level;
    diff_manchester(2*k) = level;
end

pseudo = zeros(1,N);
last_space_mark = -A;
for k = 1:N
    if bits(k) == 0
        last_space_mark = -last_space_mark;
        pseudo(k) = last_space_mark;
    end
end

t_bit = 0:bit_time:N;
full_codes = {unipolar,ami,nrz_l,nrz_i,pseudo};
full_titles = {'Unipolar NRZ','Bipolar AMI','NRZ-L','NRZ-I','Pseudoternary'};

figure('Name','Lab 5 - Problem 3: Line Coding');
for q = 1:length(full_codes)
    subplot(7,1,q);
    y = full_codes{q};
    stairs(t_bit,[y y(end)],'LineWidth',1.2);
    grid on; ylim([-1.4 1.4]); xlim([0 N]);
    ylabel('Level'); title(full_titles{q});
end

t_half = 0:0.5:N;
subplot(7,1,6);
stairs(t_half,[manchester manchester(end)],'LineWidth',1.2);
grid on; ylim([-1.4 1.4]); xlim([0 N]);
ylabel('Level'); title('Manchester (1: low-to-high, 0: high-to-low)');

subplot(7,1,7);
stairs(t_half,[diff_manchester diff_manchester(end)],'LineWidth',1.2);
grid on; ylim([-1.4 1.4]); xlim([0 N]);
ylabel('Level'); xlabel('Time (bit intervals)');
title('Differential Manchester (0: start transition; mid-bit transition always)');

for q = 1:7
    subplot(7,1,q); hold on;
    for k = 0:N
        xline(k,':','Color',[0.75 0.75 0.75]);
    end
    hold off;
    xticks(0:N);
end

fprintf('Input bit sequence: %s\n',data);
fprintf('Number of bits: %d\n',N);
fprintf('Encoding conventions are documented in this script header.\n');
