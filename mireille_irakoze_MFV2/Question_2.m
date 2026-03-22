%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%--------------- Question 2 ---------------------
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
clear; close all; clc

% Load data
load('data_8.mat');    
x = x(:);
y = yr(:);

% For having smooth curves
xx = linspace(min(x), max(x), 400)';

% *****************************
% (i) Quadratic polynomial fit
%******************************

p = polyfit(x, y, 2);           
y_poly = polyval(p, xx);

% ***********************************
% (ii) Exponential fit via log-transform with LSQ using backslash
% y = exp(b0 + b1*x + b2*x^2)
% log(y) = b0 + b1*x + b2*x^2
% ***********************************


A  = [ones(size(x)), x, x.^2];
z  = log(y);

b_lsq = A \ z;                  

Axx = [ones(size(xx)), xx, xx.^2];
y_exp_lsq = exp(Axx * b_lsq);

% ********************************
% (iii) Nonlinear fit with fminsearch
% minimize SS(b) = sum( y - exp(A*b) )^2
% initial guess = b_lsq
% *********************************


SS = @(b) sum( (y - exp(A*b)).^2 );

opts = optimset('Display','iter');
b_hat = fminsearch(SS, b_lsq, opts);

y_exp_nl = exp(Axx * b_hat);

% Produce results

fprintf('\n--- MFV Week 2, Q2 ---\n');
fprintf('polyfit coefficients [a2 a1 a0]:\n');
fprintf('a2 = %.12g, a1 = %.12g, a0 = %.12g\n', p(1), p(2), p(3));

fprintf('\nlog-LSQ exponential coefficients [b0 b1 b2]:\n');
fprintf('b0 = %.12g, b1 = %.12g, b2 = %.12g\n', b_lsq(1), b_lsq(2), b_lsq(3));

fprintf('\nnonlinear exponential coefficients [b0 b1 b2]:\n');
fprintf('b0 = %.12g, b1 = %.12g, b2 = %.12g\n', b_hat(1), b_hat(2), b_hat(3));

fprintf('\nSS (nonlinear exp) = %.12g\n', SS(b_hat));


% Plotting

figure;
plot(xx, y_poly, '-', 'LineWidth', 2); hold on
plot(xx, y_exp_lsq, '-', 'LineWidth', 2);
plot(xx, y_exp_nl,  '-', 'LineWidth', 2);
plot(x, y, 'o', 'LineWidth', 2);

xlabel('x');
ylabel('y');
title('Q2: Polynomial and exponential fits');
grid on
legend('polyfit degree 2', 'exp (log-LSQ)', 'exp (nonlinear)', 'data', 'Location', 'best');



