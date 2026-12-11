// Linear convolution using FFT with zero-padding
function y = lconv_fft(x, h)
    N1 = length(x);
    N2 = length(h);
    L = N1 + N2 - 1;
    
    x_pad = [x, zeros(1, L - N1)];
    h_pad = [h, zeros(1, L - N2)];
    
    y = real(ifft(fft(x_pad) .* fft(h_pad)));
endfunction

// Verification with Scilab built-in conv()
x = [1, 2, 3, 4, 5];
h = [2, -1, 0.5];

y_fft = lconv_fft(x, h);
y_conv = conv(x, h);

disp("Linear convolution via FFT:");
disp(y_fft);
disp("Linear convolution via conv():");
disp(y_conv);
disp("Max absolute difference:");
disp(max(abs(y_fft - y_conv)));
