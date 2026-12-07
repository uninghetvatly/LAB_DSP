clear;
clf();

// Define time index n from -5 to 3
n = -5:3;

// x(n) = {1, 0, -1, 2(n=0), 3} padded onto n = -5..3
x = [0, 0, 1, 0, -1, 2, 3, 0, 0];

// x(-n) on n = -5..3
x_rev = [0, 0, 3, 2, -1, 0, 1, 0, 0];

// Even and odd parts
xe = 0.5 * (x + x_rev);
xo = 0.5 * (x - x_rev);

// Shift xe(n) left by 2 to get xe(n+2)
xe_shift = [xe(3:$), 0, 0];

// Compute complex signal y(n) = -j*xo(n) + xe(n+2)
y = -%i * xo + xe_shift;

// Plot Real Part of y(n)
subplot(2, 1, 1);
plot2d3(n, real(y), style=2);
plot(n, real(y), 'bo');
ax1 = gca();
ax1.data_bounds = [-5.5, -0.5; 3.5, 2.5];
title("Real Part Re{y(n)}");
xlabel("Sample n");
ylabel("Re{y(n)}");
xgrid();

// Plot Imaginary Part of y(n)
subplot(2, 1, 2);
plot2d3(n, imag(y), style=5);
plot(n, imag(y), 'ro');
ax2 = gca();
ax2.data_bounds = [-5.5, -2.5; 3.5, 2.5];
title("Imaginary Part Im{y(n)}");
xlabel("Sample n");
ylabel("Im{y(n)}");
xgrid();
