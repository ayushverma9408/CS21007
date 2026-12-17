clc; close all;
% Run all three programming problems in Lab 5.
folder = fileparts(mfilename('fullpath'));
run(fullfile(folder,'Problem 1 - Text to Signals.m'));
run(fullfile(folder,'Problem 2 - Analog Modulation.m'));
run(fullfile(folder,'Problem 3 - Line Coding.m'));
