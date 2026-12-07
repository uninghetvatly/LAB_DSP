clear;
clf();

// Parameters (normalized to A = 1, a = 1 > 0)
A = 1;
a = 1;

// Frequency range F (Hz)
F = linspace(-2, 2, 1000);
Omega = 2 * %pi * F;

// (a) Causal exponential: xa(t) = A * exp(-a*t) * u(t)
// CTFT: Xa(F) = A / (a + j*2*pi*F)
Xa_1 = A ./ (a + %i * Omega);
mag_1 = abs(Xa_1);
phase_1 = atan(imag(Xa_1), real(Xa_1));

// (b) Two-sided exponential: xa(t) = A * exp(-a*|t|)
// CTFT: Xa(F) = (2*a*A) / (a^2 + (2*pi*F)^2)
Xa_2 = (2 * a * A) ./ (a^2 + Omega.^2);
mag_2 = abs(Xa_2);
phase_2 = atan(imag(Xa_2), real(Xa_2));

// Plot (a) Magnitude Spectrum
subplot(2, 2, 1);
plot(F, mag_1, 'b', 'LineWidth', 2);
title("(a) Magnitude Spectrum |Xa(F)|");
xlabel("Frequency F (Hz)");
ylabel("Magnitude");
xgrid();

// Plot (a) Phase Spectrum
subplot(2, 2, 2);
plot(F, phase_1, 'r', 'LineWidth', 2);
title("(a) Phase Spectrum arg(Xa(F))");
xlabel("Frequency F (Hz)");
ylabel("Phase (radians)");
xgrid();

// Plot (b) Magnitude Spectrum
subplot(2, 2, 3);
plot(F, mag_2, 'b', 'LineWidth', 2);
title("(b) Magnitude Spectrum |Xa(F)|");
xlabel("Frequency F (Hz)");
ylabel("Magnitude");
xgrid();

// Plot (b) Phase Spectrum
subplot(2, 2, 4);
plot(F, phase_2, 'r', 'LineWidth', 2);
ax = gca();
ax.data_bounds = [-2, -2; 2, 2];
title("(b) Phase Spectrum arg(Xa(F))");
xlabel("Frequency F (Hz)");
ylabel("Phase (radians)");
xgrid();
