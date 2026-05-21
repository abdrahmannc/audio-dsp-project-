% =========================================================
% Project: DSP Audio Feature Pipeline
% File: main.m
% Author: Abderrahmane Mohamed Cheikh
% Date: 2026-05-21
% Description: Orchestrates full audio analysis pipeline
% =========================================================

clear; clc;

% =========================
% PROJECT SETUP
% =========================
base = fileparts(mfilename('fullpath'));
addpath(genpath(base));

signals_path = fullfile(base, 'signals');
results_path = fullfile(base, 'results');

% create folders
mkdir(fullfile(results_path,'waveforms'));
mkdir(fullfile(results_path,'fft'));
mkdir(fullfile(results_path,'spectrograms'));
mkdir(fullfile(results_path,'summary'));

% =========================
% LOAD FILES
% =========================
files = dir(fullfile(signals_path, '*.wav'));

all_features = [];

% =========================
% MAIN LOOP
% =========================
for i = 1:length(files)

    file_path = fullfile(files(i).folder, files(i).name);
    [x, Fs] = audioread(file_path);

    % =========================
    % FEATURES
    % =========================
    feat_rms = compute_rms(x);
    feat_centroid = spectral_centroid(x, Fs);

    all_features = [all_features; feat_rms, feat_centroid];

    % =========================
    % WAVEFORM
    % =========================
    figure('Visible','off');
    t = (0:length(x)-1)/Fs;

    plot(t, x);
    title(['Waveform - ' files(i).name]);
    xlabel('Time (s)');
    ylabel('Amplitude');

    saveas(gcf, fullfile(results_path,'waveforms', [files(i).name '_wave.png']));
    close;

    % =========================
    % FFT 
    % =========================
    figure('Visible','off');

    N = length(x);
    X = abs(fft(x));
    f = (0:N-1)*(Fs/N);

    half = floor(N/2);

    plot(f(1:half), X(1:half));

    title(['FFT - ' files(i).name]);
    xlabel('Frequency (Hz)');
    ylabel('Magnitude');

    saveas(gcf, fullfile(results_path,'fft', [files(i).name '_fft.png']));
    close;

    % =========================
    % SPECTROGRAM
    % =========================
    figure('Visible','off');

    spectrogram(x, 256, 200, 512, Fs, 'yaxis');
    title(['Spectrogram - ' files(i).name]);

    saveas(gcf, fullfile(results_path,'spectrograms', [files(i).name '_spec.png']));
    close;

end

% =========================
% SAVE FEATURES
% =========================
save(fullfile(results_path, 'features.mat'), 'all_features');

% =========================
% LOAD & DISPLAY
% =========================
data = load(fullfile(results_path, 'features.mat'));
disp(data.all_features);

% =========================
% FEATURE SPACE PLOT
% =========================
figure;

scatter(all_features(:,1), all_features(:,2), 100, 'filled');
grid on;

xlabel('RMS Root Mean Square');
ylabel('Spectral Centroid');
title('Audio Feature Space');

saveas(gcf, fullfile(results_path,'summary','feature_space.png'));
