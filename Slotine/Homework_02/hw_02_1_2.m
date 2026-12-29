[x, y] = meshgrid(linspace(-30, 30, 25));
dxdt = -y + x.*(1 - x.^2 - y.^1);
dydt = x + x.*(1 - x.^2 - y.^1);
s = hypot(dxdt, dydt);
s(s == 0) = 1;

figure(1)
quiver(x, y, dxdt./s, dydt./s);
axis equal
xlim([-30 30]); ylim([-30 30])
grid on
xlabel('x'); ylabel('y')
title("Direction field from -30 to 30")

[x, y] = meshgrid(linspace(-3, 3, 25));
dxdt = -y + x.*(1 - x.^2 - y.^1);
dydt = x + x.*(1 - x.^2 - y.^1);

s = hypot(dxdt, dydt);
s(s == 0) = 1;

figure(2)
quiver(x, y, dxdt./s, dydt./s);
axis equal
xlim([-3 3]); ylim([-3 3])
grid on
xlabel('x'); ylabel('y')
title("Direction field from -3 to 3")
