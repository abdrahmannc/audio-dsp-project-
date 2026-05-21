function [f, X] = compute_fft(x, Fs)

    N = length(x);

    X = abs(fft(x));
    f = (0:N-1)*(Fs/N);

end