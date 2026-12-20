% Problem 2.2: direction field of Van der Pol's equation (m = c = k = 1)
%   zddot = -2(z^2 - 1)*zdot - z
f = @(z,zdot) zdot;
g = @(z,zdot) -2*(z.^2 - 1).*zdot - z;

L = 5;           % plot range, +/-L on both axes
N = 25;          % arrows per axis

[z, zdot] = meshgrid(linspace(-L, L, N));
u = f(z,zdot);
v = g(z,zdot);

% Unit-length arrows: show direction only
s = hypot(u,v);
s(s == 0) = 1;   % equilibrium point, avoid 0/0

figure(1)
quiver(z, zdot, u./s, v./s, 0.6)
hold on
plot(0, 0, 'ro', 'MarkerFaceColor', 'r')
hold off
axis equal
xlim([-L L]); ylim([-L L])
grid on
xlabel('z'); ylabel('dz/dt')
title(sprintf('Direction field, z and dz/dt from %d to %d', -L, L))
