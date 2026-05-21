function feat = extract_features(x, Fs)

    rms_val = sqrt(mean(x.^2));

    N = length(x);
    X = abs(fft(x));

    f = (0:N-1)*(Fs/N);

    Xh = X(1:floor(N/2));
    fh = f(1:floor(N/2));

    centroid = sum(fh .* Xh') / sum(Xh + eps);

    feat = [rms_val, centroid];

end