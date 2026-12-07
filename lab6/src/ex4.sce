clear;
clf();

// Frequency range from -pi to pi
w = linspace(-%pi, %pi, 1000);

// Frequency response H(w)
H = 1 ./ (1 + 0.1 * exp(-%i * w) + 0.2 * exp(-%i * 2 * w));
mag_H = abs(H);
phase_H = atan(imag(H), real(H));

// Plot Amplitude Spectrum
subplot(2, 1, 1);
plot(w, mag_H, 'b', 'LineWidth', 2);
title("Amplitude Spectrum |H(w)|");
xlabel("Frequency w (rad/sample)");
ylabel("Magnitude");
xgrid();

// Plot Phase Spectrum
subplot(2, 1, 2);
plot(w, phase_H, 'r', 'LineWidth', 2);
title("Phase Spectrum arg(H(w))");
xlabel("Frequency w (rad/sample)");
ylabel("Phase (radians)");
xgrid();
