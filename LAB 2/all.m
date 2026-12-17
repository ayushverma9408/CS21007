clc; close all;
% Run both assignments belonging to Lab 2.
folder = fileparts(mfilename('fullpath'));
run(fullfile(folder,'Assignment 1.m'));
run(fullfile(folder,'Assignment 2.m'));
