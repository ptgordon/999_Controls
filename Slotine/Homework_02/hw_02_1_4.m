% Problem 1.4: trajectories of
%   xdot = -y + x(1 - x^2 - y^2)
%   ydot =  x + y(1 - x^2 - y^2)
% State vector: X(1) = x, X(2) = y

% Step 1: the system as one vector function of (t, X)
F = @(t,X) [-X(2) + X(1)*(1 - X(1)^2 - X(2)^2);
             X(1) + X(2)*(1 - X(1)^2 - X(2)^2)];

% Step 2: check F by hand at (0.1, 0): expect [0.099; 0.1]
F_check = F(0, [0.1; 0])

% Tighter tolerance than the default, so the plotted curves are smooth
opts = odeset('RelTol', 1e-6);

% Step 3: solve from an initial condition inside the limit cycle
[t, X] = ode23(F, [0 20], [0.1; 0], opts);

% Step 6: solve from an initial condition outside the limit cycle
[t2, X2] = ode23(F, [0 20], [2; 2], opts);

% Step 4: final radius of each trajectory
r_final_inside  = hypot(X(end,1),  X(end,2))
r_final_outside = hypot(X2(end,1), X2(end,2))

% Step 5: phase portrait (1.4a)
figure(1)
plot(X(:,1), X(:,2))
hold on
plot(X2(:,1), X2(:,2))
hold off
axis equal
grid on
xlabel('x'); ylabel('y')
legend('Start (0.1, 0), inside', 'Start (2, 2), outside', 'Location', 'southeast')
title('Phase portrait')

% Step 5: time domain (1.4b)
figure(2)
plot(t, X(:,1))
hold on
plot(t2, X2(:,1))
hold off
grid on
xlabel('t'); ylabel('x(t)')
legend('Start (0.1, 0), inside', 'Start (2, 2), outside')
title('x(t) versus time')
