clear;
clf();

// Fundamental period N = 6 (one period from n = 0 to 5)
N = 6;
x_period = [3, 2, 1, 0, 1, 2];

// (a) Periodic signal x(n) over two periods (-6 <= n <= 5)
n = -6:5;
x_n = [x_period, x_period];

// Fourier series coefficients ck for k = 0 to N-1
k = 0:N-1;
ck = fft(x_period) / N;

// Clean negligible floating-point noise before computing phase
ck_clean = clean(ck, 1e-10);
mag_ck = abs(ck_clean);
phase_ck = atan(imag(ck_clean), real(ck_clean));

// Plot x(n)
subplot(3, 1, 1);
plot2d3(n, x_n, style=2);
plot(n, x_n, 'bo');
title("(a) Periodic Signal x(n)");
xlabel("Sample n");
ylabel("x(n)");
xgrid();

// Plot Magnitude Spectrum |ck|
subplot(3, 1, 2);
plot2d3(k, mag_ck, style=2);
plot(k, mag_ck, 'bo');
title("(a) Magnitude Spectrum |c_k|");
xlabel("Harmonic index k");
ylabel("|c_k|");
xgrid();

// Plot Phase Spectrum arg(ck)
subplot(3, 1, 3);
plot2d3(k, phase_ck, style=5);
plot(k, phase_ck, 'ro');
ax = gca();
ax.data_bounds = [0, -1; 5, 1];
title("(a) Phase Spectrum arg(c_k)");
xlabel("Harmonic index k");
ylabel("Phase (radians)");
xgrid();

// (b) Verify Parseval's relation
P_time = sum(abs(x_period).^2) / N;
P_freq = sum(abs(ck).^2);

disp("Time-domain power P_time = " + string(P_time));
disp("Frequency-domain power P_freq = " + string(P_freq));
