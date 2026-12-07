clear;
clf();

// Parameters (normalized to tau = 1, Tp = 2*tau = 2)
tau = 1;
Tp = 2 * tau;

// (a) Continuous spectrum Xa(F)
F = linspace(-4, 4, 1000);
Xa = zeros(F);
for i = 1:length(F)
    if abs(F(i)) < 1e-12 then
        Xa(i) = tau;
    else
        Xa(i) = tau * (sin(%pi * F(i) * tau) / (%pi * F(i) * tau))^2;
    end
end

mag_Xa = abs(Xa);
phase_Xa = atan(imag(Xa), real(Xa));

// (b) & (c) Periodic extension xp(t) and Fourier coefficients ck = (1/Tp)*Xa(k/Tp)
k = -8:8;
Fk = k / Tp;
ck = zeros(k);
for i = 1:length(k)
    if k(i) == 0 then
        ck(i) = tau / Tp;
    else
        ck(i) = (tau / Tp) * (sin(%pi * k(i) * tau / Tp) / (%pi * k(i) * tau / Tp))^2;
    end
end

// Plot (a) Magnitude Spectrum |Xa(F)|
subplot(3, 1, 1);
plot(F, mag_Xa, 'b', 'LineWidth', 2);
title("(a) Magnitude Spectrum |Xa(F)| (tau = 1)");
xlabel("Frequency F (Hz)");
ylabel("|Xa(F)|");
xgrid();

// Plot (a) Phase Spectrum arg(Xa(F))
subplot(3, 1, 2);
plot(F, phase_Xa, 'r', 'LineWidth', 2);
ax = gca();
ax.data_bounds = [-4, -1; 4, 1];
title("(a) Phase Spectrum arg(Xa(F))");
xlabel("Frequency F (Hz)");
ylabel("Phase (radians)");
xgrid();

// Plot (b)-(c) Scaled Continuous Envelope (1/Tp)*Xa(F) vs Discrete Coefficients ck
subplot(3, 1, 3);
plot(F, Xa / Tp, 'k--', 'LineWidth', 1.5);
plot2d3(Fk, ck, style=2);
plot(Fk, ck, 'bo');
title("(b)-(c) Fourier Coefficients ck vs Envelope (1/Tp)*Xa(F) (Tp = 2*tau)");
xlabel("Frequency F = k/Tp (Hz)");
ylabel("Amplitude");
legend(["(1/Tp)*Xa(F)"; "ck"]);
xgrid();
