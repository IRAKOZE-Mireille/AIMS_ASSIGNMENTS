%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%--------------- Question 1 ---------------------
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Fit the algebraic temperature model using least squares (fminsearch)

clear; close all; clc

% Data 
t_meas = [0:60:540, 840, 1020, 1320]';
T_meas = [31 28 24 20 17.5 15.5 13.5 12 11 10 8 7 6.5]';

% Constants 
T0 = 31;
Ta = 23;
Tw = 5;

% Model 
% theta = [k1; k2]

Tmodel = @(t,theta) ...
    ( T0 - (theta(1)*Tw + theta(2)*Ta)/(theta(1)+theta(2)) ) .* exp(-(theta(1)+theta(2)).*t) ...
    + (theta(1)*Tw + theta(2)*Ta)/(theta(1)+theta(2));

% Calculating objective: SS(theta)
SS = @(theta) sum( (T_meas - Tmodel(t_meas,theta)).^2 );

% Initial guess 
theta0 = [0.001; 0.0001];

% Optimization
opts = optimset('Display','iter');
theta_hat = fminsearch(SS, theta0, opts);

k1_hat = theta_hat(1);
k2_hat = theta_hat(2);
SS_hat = SS(theta_hat);

% Produce results 
fprintf('\n--- MFV Week 2, Q1 ---\n');
fprintf('k1_hat = %.12g\n', k1_hat);
fprintf('k2_hat = %.12g\n', k2_hat);
fprintf('SS_hat = %.12g\n', SS_hat);

% Plotting
t_fit = linspace(min(t_meas), max(t_meas), 400)';
T_fit = Tmodel(t_fit, theta_hat);

figure;
plot(t_fit, T_fit, '-', 'LineWidth', 2); hold on
plot(t_meas, T_meas, 'o', 'LineWidth', 2);
xlabel('t');
ylabel('T(t)');
title('Q1: Model fit (line) and measured data (circles)');
grid on


