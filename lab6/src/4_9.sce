clear;
clf();

// Frequency vector from -pi to pi
w = linspace(-%pi, %pi, 1000);

// Part (a): x(n) = u(n) - u(n-6) => 1 for n = 0..5
na = 0:5;
xa = ones(1, 6);
Xa = xa * exp(-%i * na' * w);

// Part (f): x(n) = 2 - 0.5*n for |n| <= 4
nf = -4:4;
xf = 2 - 0.5 * nf;
Xf = xf * exp(-%i * nf' * w);

// Part (g): x(n) = {-2, -1, 0, 1, 2} for n = -2..2
ng = -2:2;
xg = [-2, -1, 0, 1, 2];
Xg = xg * exp(-%i * ng' * w);

// Plot (a) Magnitude and Phase
subplot(3, 2, 1);
plot(w, abs(Xa), 'b', 'LineWidth', 2);
title("(a) Magnitude |X(w)|");
xlabel("w (rad/sample)");
ylabel("Magnitude");
xgrid();

subplot(3, 2, 2);
plot(w, atan(imag(Xa), real(Xa)), 'r', 'LineWidth', 2);
title("(a) Phase arg(X(w))");
xlabel("w (rad/sample)");
ylabel("Phase (rad)");
xgrid();

// Plot (f) Magnitude and Phase
subplot(3, 2, 3);
plot(w, abs(Xf), 'b', 'LineWidth', 2);
title("(f) Magnitude |X(w)|");
xlabel("w (rad/sample)");
ylabel("Magnitude");
xgrid();

subplot(3, 2, 4);
plot(w, atan(imag(Xf), real(Xf)), 'r', 'LineWidth', 2);
title("(f) Phase arg(X(w))");
xlabel("w (rad/sample)");
ylabel("Phase (rad)");
xgrid();

// Plot (g) Magnitude and Phase
subplot(3, 2, 5);
plot(w, abs(Xg), 'b', 'LineWidth', 2);
title("(g) Magnitude |X(w)|");
xlabel("w (rad/sample)");
ylabel("Magnitude");
xgrid();

subplot(3, 2, 6);
plot(w, atan(imag(Xg), real(Xg)), 'r', 'LineWidth', 2);
title("(g) Phase arg(X(w))");
xlabel("w (rad/sample)");
ylabel("Phase (rad)");
xgrid();
