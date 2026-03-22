%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%--------------- Question 4 ---------------------
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear; close all; clc

% Data 
x = [0.0 1.0 1.0 2.0 1.8 3.0 4.0 5.2 6.5 8.0 10.0]';
y = [5.00 5.04 5.12 5.28 5.48 5.72 6.00 6.32 6.68 7.08 7.52]';

% Model
A = [ones(size(x)), x];

% LSQ estimate
theta_hat = A \ y;
yhat = A * theta_hat;
e = y - yhat;
SS = sum(e.^2);

% Measurement error estimate from repeated measurements 
idx = find(x == 1.0);
y_rep = y(idx);

% sample variance 
sigma2_hat = var(y_rep, 0);   

% Covariance matrix
Cov_theta = sigma2_hat * inv(A' * A);

% Standard errors and t-values
SE = sqrt(diag(Cov_theta));
tvals = theta_hat ./ SE;

% R^2
SS_tot = sum( (y - mean(y)).^2 );
R2 = 1 - SS/SS_tot;

% Print results
fprintf('\n--- MFV Week 2, Q4 ---\n');
fprintf('theta0_hat = %.12g\n', theta_hat(1));
fprintf('theta1_hat = %.12g\n', theta_hat(2));
fprintf('sigma2_hat = %.12g\n', sigma2_hat);
fprintf('\nCov(theta_hat) = \n');
disp(Cov_theta);
fprintf('t0 = %.12g\n', tvals(1));
fprintf('t1 = %.12g\n', tvals(2));
fprintf('R2 = %.12g\n', R2);

% Plot (line = fit, circles = data)
xx = linspace(min(x), max(x), 300)';
Axx = [ones(size(xx)), xx];
yy = Axx * theta_hat;

figure;
plot(xx, yy, '-', 'LineWidth', 2); hold on
plot(x, y, 'o', 'LineWidth', 2);
xlabel('x');
ylabel('y');
title('Q4: Straight-line fit');
grid on


