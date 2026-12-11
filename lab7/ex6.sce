// Function 1: Circular convolution using FFT
function y = cconv_fft(x, h)
    X = fft(x);
    H = fft(h);
    y = real(ifft(X .* H));
endfunction

// Function 2: Direct circular convolution (without DFT/FFT)
function y = cconv_direct(x, h)
    N = length(x);
    y = zeros(1, N);
    for n = 0:N-1
        s = 0;
        for m = 0:N-1
            idx = modulo(n - m, N);
            if idx < 0 then
                idx = idx + N;
            end
            s = s + x(m + 1) * h(idx + 1);
        end
        y(n + 1) = s;
    end
endfunction

// Verification using signals from Exercise 4
g = [1, 2, 1, -1];
h = [0, 1/3, -1/3, 1/3];

y_fft = cconv_fft(g, h);
y_dir = cconv_direct(g, h);

disp("Circular convolution via FFT:");
disp(y_fft);
disp("Direct circular convolution:");
disp(y_dir);
disp("Max absolute difference:");
disp(max(abs(y_fft - y_dir)));
