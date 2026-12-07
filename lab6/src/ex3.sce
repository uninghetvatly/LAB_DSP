clear;
clf();

// Frequency range from -pi to pi
w = linspace(-%pi, %pi, 1000);

// 1. x1(n) = 0.1^n * u(n)
// DTFT: X1(w) = 1 / (1 - 0.1 * exp(-j*w))
X1 = 1 ./ (1 - 0.1 * exp(-%i * w));
mag_X1 = abs(X1);
phase_X1 = atan(imag(X1), real(X1));

// 2. x2(n) = delta(n) + delta(n-1) + delta(n-2) + delta(n-3)
// DTFT: X2(w) = 1 + exp(-j*w) + exp(-j*2*w) + exp(-j*3*w)
X2 = 1 + exp(-%i * w) + exp(-%i * 2 * w) + exp(-%i * 3 * w);
mag_X2 = abs(X2);
phase_X2 = atan(imag(X2), real(X2));

// Plot Amplitude Spectrum of x1(n)
subplot(2, 2, 1);
plot(w, mag_X1, 'b', 'LineWidth', 2);
title("Amplitude Spectrum |X1(w)|");
xlabel("Frequency w (rad/sample)");
ylabel("Magnitude");
xgrid();

// Plot Phase Spectrum of x1(n)
subplot(2, 2, 2);
plot(w, phase_X1, 'r', 'LineWidth', 2);
title("Phase Spectrum arg(X1(w))");
xlabel("Frequency w (rad/sample)");
ylabel("Phase (radians)");
xgrid();

// Plot Amplitude Spectrum of x2(n)
subplot(2, 2, 3);
plot(w, mag_X2, 'b', 'LineWidth', 2);
title("Amplitude Spectrum |X2(w)|");
xlabel("Frequency w (rad/sample)");
ylabel("Magnitude");
xgrid();

// Plot Phase Spectrum of x2(n)
subplot(2, 2, 4);
plot(w, phase_X2, 'r', 'LineWidth', 2);
title("Phase Spectrum arg(X2(w))");
xlabel("Frequency w (rad/sample)");
ylabel("Phase (radians)");
xgrid();
