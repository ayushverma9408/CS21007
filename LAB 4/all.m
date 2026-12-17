clc; close all;
% Run both Fourier Series and Fourier Transform assignments.
folder = fileparts(mfilename('fullpath'));
run(fullfile(folder,'Assignment 1.m'));
run(fullfile(folder,'Assignment 2.m'));
