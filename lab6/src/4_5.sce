clear;
clf();

// Fundamental period N = 8
N = 8;
n = 0:N-1;

// Signal x(n) over one period
x = 2 + 2*cos(%pi*n/4) + cos(%pi*n/2) + 0.5*cos(3*%pi*n/4);

// Fourier series coefficients c_k and Power Density Spectrum |c_k|^2
k = 0:N-1;
ck = clean(fft(x) / N, 1e-10);
PSD = abs(ck).^2;

// (a) Plot Power Density Spectrum
plot2d3(k, PSD, style=2);
plot(k, PSD, 'bo');
ax = gca();
ax.data_bounds = [-0.5, 0; 7.5, 4.5];
title("(a) Power Density Spectrum |c_k|^2");
xlabel("Harmonic index k");
ylabel("Power |c_k|^2");
xgrid();

// (b) Evaluate average power of the signal
P_freq = sum(PSD);
P_time = sum(abs(x).^2) / N;

disp("Power (frequency domain) P_x = " + string(P_freq));
disp("Power (time domain) P_x = " + string(P_time));
