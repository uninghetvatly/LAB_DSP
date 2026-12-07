clear;
clf();

// Parameters (normalized to A = 1, tau = 1)
A = 1;
tau = 1;

// Harmonic indices k and corresponding frequencies F_k = k / tau
k = -10:10;
F = k / tau;

// Fourier series coefficients c_k and Power Spectral Density |c_k|^2
c_k = (2 * A) ./ (%pi * (1 - 4 * k.^2));
PSD = abs(c_k).^2;

// Plot discrete Power Spectral Density
plot2d3(F, PSD, style=2);
plot(F, PSD, 'bo');
title("Power Spectral Density |c_k|^2 of Full-Wave Rectified Sinusoid (A=1, tau=1)");
xlabel("Frequency F (Hz)");
ylabel("Power |c_k|^2");
xgrid();

// Numerical check for Parseval's relation (part d)
P_time = (A^2) / 2;
P_freq = sum(PSD);
disp("Time-domain power P_x = " + string(P_time));
disp("Frequency-domain power sum(|c_k|^2) = " + string(P_freq));
