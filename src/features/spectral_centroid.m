function c = spectral_centroid(x, Fs)

    N = length(x);
    X = abs(fft(x));

    f = (0:N-1)*(Fs/N);

    X = X(1:floor(N/2));
    f = f(1:floor(N/2));

    c = sum(f .* X') / sum(X + eps);

end