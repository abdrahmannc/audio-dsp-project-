function compute_spectrogram(x, Fs)

    window = 256;
    overlap = 128;
    nfft = 512;

    spectrogram(x, window, overlap, nfft, Fs, 'yaxis');

    colormap jet;

end