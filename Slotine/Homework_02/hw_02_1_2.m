% Problem 1.2: direction field of
%   xdot = -y + x(1 - x^2 - y^2)
%   ydot =  x + y(1 - x^2 - y^2)
f = @(x,y) -y + x.*(1 - x.^2 - y.^2);
g = @(x,y)  x + y.*(1 - x.^2 - y.^2);

lims = [30 3];   % (a) +/-30, (b) +/-3
N = 25;          % arrows per axis

for n = 1:2
    L = lims(n);
    [x, y] = meshgrid(linspace(-L, L, N));
    u = f(x,y);
    v = g(x,y);

    % Unit-length arrows: show direction only, since speed grows like r^3
    s = hypot(u,v);
    s(s == 0) = 1;   % equilibrium point, avoid 0/0

    figure(n)
    quiver(x, y, u./s, v./s, 0.6)
    hold on
    plot(0, 0, 'ro', 'MarkerFaceColor', 'r')
    hold off
    axis equal
    xlim([-L L]); ylim([-L L])
    grid on
    xlabel('x'); ylabel('y')
    title(sprintf('Direction field, x and y from %d to %d', -L, L))
end
