function [Ahat, Bhat] = simulate_AB(theta, t_meas, T, Tref, R)
    k1ref = theta(1); E1 = theta(2);
    k2ref = theta(3); E2 = theta(4);

    k1 = k1ref * exp((E1/R) * (1/T - 1/Tref));
    k2 = k2ref * exp((E2/R) * (1/T - 1/Tref));

    s0 = [1; 0; 0];   % [A;B;C]
    ode = @(t,s) rhs_ABC(t, s, k1, k2);

    % Solve exactly at measurement times
    [~, S] = ode23(ode, t_meas, s0);

    Ahat = S(:,1);
    Bhat = S(:,2);
end