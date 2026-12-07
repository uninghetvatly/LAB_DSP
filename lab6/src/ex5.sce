clear;
clf();

// Frequency range from -pi to pi
w = linspace(-%pi, %pi, 1000);

// Output spectrum Y(w) = H(w) * X(w)
H = 1 + exp(-%i * w);
X = 1 ./ (1 - 0.5 * exp(-%i * w));
Y = H .* X;

mag_Y = abs(Y);
phase_Y = atan(imag(Y), real(Y));

// Plot Amplitude Spectrum
subplot(2, 1, 1);
plot(w, mag_Y, 'b', 'LineWidth', 2);
title("Amplitude Spectrum |Y(w)|");
xlabel("Frequency w (rad/sample)");
ylabel("Magnitude");
xgrid();

// Plot Phase Spectrum
subplot(2, 1, 2);
plot(w, phase_Y, 'r', 'LineWidth', 2);
title("Phase Spectrum arg(Y(w))");
xlabel("Frequency w (rad/sample)");
ylabel("Phase (radians)");
xgrid();
