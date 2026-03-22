function val = SS_Q3(theta, t_meas, y, T1, T2, Tref, R)
    % Enforce positivity (simple lecture-style guard)
    if any(theta <= 0)
        val = 1e12;
        return
    end

    [A1,B1] = simulate_AB(theta, t_meas, T1, Tref, R);
    [A2,B2] = simulate_AB(theta, t_meas, T2, Tref, R);

    yhat = [A1; B1; A2; B2];
    e = y - yhat;
    val = sum(e.^2);
end