%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%--------------- Question 5 ---------------------
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear; close all; clc

% Load data
load('xy.mat');      
x = xy(:,1);
y = xy(:,2);

n = length(y);

% Model
model = @(x,theta) theta(1) .* x .* exp(1 + theta(2).*x.^2);

% calculating Objective SS
SS = @(theta) sum( (y - model(x,theta)).^2 );

% Initial guess 
theta0 = [2; 0.5];

% Nonlinear fit
opts = optimset('Display','iter');
theta_hat = fminsearch(SS, theta0, opts);

theta1_hat = theta_hat(1);
theta2_hat = theta_hat(2);
SS_hat = SS(theta_hat);

% Residual variance estimate
sigma2_hat = SS_hat / (n - 2);

% Analytical Jacobian J at theta_hat
E = exp(1 + theta2_hat .* x.^2);

dtheta1 = x .* E;                  
dtheta2 = theta1_hat .* x.^3 .* E; 

J = [dtheta1, dtheta2];

% Approximate covariance matrix
Cov_theta = sigma2_hat * inv(J' * J);

% Standard errors
SE = sqrt(diag(Cov_theta));

% Print results
fprintf('\n--- MFV Week 2, Q5 ---\n');
fprintf('theta1_hat = %.12g\n', theta1_hat);
fprintf('theta2_hat = %.12g\n', theta2_hat);
fprintf('SS_hat     = %.12g\n', SS_hat);
fprintf('sigma2_hat = %.12g\n', sigma2_hat);

fprintf('\nCov(theta_hat) = \n');
disp(Cov_theta);

fprintf('SE(theta1) = %.12g\n', SE(1));
fprintf('SE(theta2) = %.12g\n', SE(2));

% Plot (line = model, circles = data)
xx = linspace(min(x), max(x), 400)';
yy = model(xx, theta_hat);

figure;
plot(xx, yy, '-', 'LineWidth', 2); hold on
plot(x, y, 'o', 'LineWidth', 2);
xlabel('x');
ylabel('y');
title('Q5: Nonlinear model fit');
grid on


