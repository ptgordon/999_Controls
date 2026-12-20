% Problem 2.4: trajectories of Van der Pol's equation (m = c = k = 1)
%   zddot = -2(z^2 - 1)*zdot - z
% State vector: X(1) = z, X(2) = zdot
F = @(t,X) [X(2);
            -2*(X(1)^2 - 1)*X(2) - X(1)];

% Tighter tolerance than the default, so the plotted curves are smooth
opts = odeset('RelTol', 1e-6);

% One initial condition inside the limit cycle, one outside
[t, X]   = ode23(F, [0 30], [0.1; 0], opts);
[t2, X2] = ode23(F, [0 30], [3; 3], opts);

% Peak values once each trajectory has settled (t > 15)
z_max_inside     = max(X(t > 15, 1))
z_max_outside    = max(X2(t2 > 15, 1))
zdot_max_inside  = max(X(t > 15, 2))
zdot_max_outside = max(X2(t2 > 15, 2))

% Phase portrait (2.4a)
figure(1)
plot(X(:,1), X(:,2))
hold on
plot(X2(:,1), X2(:,2))
hold off
grid on
xlabel('z'); ylabel('dz/dt')
legend('Start (0.1, 0), inside', 'Start (3, 3), outside', 'Location', 'southeast')
title('Phase portrait')

% Time domain (2.4b)
figure(2)
plot(t, X(:,1))
hold on
plot(t2, X2(:,1))
hold off
grid on
xlabel('t'); ylabel('z(t)')
legend('Start (0.1, 0), inside', 'Start (3, 3), outside')
title('z(t) versus time')
