%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%--------------- Question 3 ---------------------
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
clear; close all; clc

% Constants
R    = 8.314;
Tref = 300;

% Temperatures
T1 = 282;
T2 = 313;

% Time points
t_meas = (0:9)';

% Data at T = 282 K  
A1 = [1.000 0.504 0.186 0.218 0.022 0.102 0.058 0.064 0.000 0.082]';
B1 = [0.000 0.416 0.489 0.595 0.506 0.493 0.458 0.394 0.335 0.309]';

% Data at T = 313 K  
A2 = [1.000 0.415 0.156 0.196 0.055 0.011 0.000 0.032 0.000 0.079]';
B2 = [0.000 0.518 0.613 0.644 0.444 0.435 0.323 0.390 0.149 0.222]';

% put measured data into one vector y 
y = [A1; B1; A2; B2];

% Initial guess 
theta0 = [1; 1e4; 1; 1e4];   

% calculating objective function SS(theta)
SS = @(theta) SS_Q3(theta, t_meas, y, T1, T2, Tref, R);

% Optimization
opts = optimset('Display','iter');
theta_hat = fminsearch(SS, theta0, opts);

k1ref_hat = theta_hat(1);
E1_hat    = theta_hat(2);
k2ref_hat = theta_hat(3);
E2_hat    = theta_hat(4);

SS_hat = SS(theta_hat);

% Print results
fprintf('\n--- MFV Week 2, Q3 ---\n');
fprintf('k1ref_hat = %.12g\n', k1ref_hat);
fprintf('E1_hat    = %.12g\n', E1_hat);
fprintf('k2ref_hat = %.12g\n', k2ref_hat);
fprintf('E2_hat    = %.12g\n', E2_hat);
fprintf('SS_hat    = %.12g\n', SS_hat);

% Simulate with fitted parameters for plotting
[Ah1,Bh1] = simulate_AB(theta_hat, t_meas, T1, Tref, R);
[Ah2,Bh2] = simulate_AB(theta_hat, t_meas, T2, Tref, R);

% Plotting
figure;

subplot(1,2,1)
plot(t_meas, Ah1, '-', 'LineWidth', 2); hold on
plot(t_meas, Bh1, '-', 'LineWidth', 2);
plot(t_meas, A1,  'o', 'LineWidth', 2);
plot(t_meas, B1,  'o', 'LineWidth', 2);
xlabel('time'); ylabel('concentration');
title('T = 282 K');
grid on
legend('A model','B model','A data','B data','Location','best');

subplot(1,2,2)
plot(t_meas, Ah2, '-', 'LineWidth', 2); hold on
plot(t_meas, Bh2, '-', 'LineWidth', 2);
plot(t_meas, A2,  'o', 'LineWidth', 2);
plot(t_meas, B2,  'o', 'LineWidth', 2);
xlabel('time'); ylabel('concentration');
title('T = 313 K');
grid on
legend('A model','B model','A data','B data','Location','best');







