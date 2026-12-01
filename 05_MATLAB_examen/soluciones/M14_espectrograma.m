% M14 - Chirp y espectrograma (Sesion 5, Ej. 4)
% Necesita spectrogram (Signal Processing Toolbox en MATLAB; paquete signal en Octave)
clear; clc; close all;
fs = 8000; t = 0:1/fs:2;
y = chirp(t, 220, 2, 880);             % de 220 Hz a 880 Hz en 2 s
% sound(y, fs);                        % descomenta para escucharlo
figure; plot(t, y); xlim([0 0.05]); title('Chirp (primeros 50 ms)');
L = 600;
figure;
subplot(2,1,1); spectrogram(y, hamming(L), L/2, [], fs, 'yaxis'); title('Hamming L = 600');
subplot(2,1,2); spectrogram(y, rectwin(L), L/2, [], fs, 'yaxis'); title('Rectangular L = 600');
% Rectangular: mas fuga espectral (lobulos laterales altos).
% Ventana corta: buena resolucion temporal y mala frecuencial; larga, al reves (Gabor).
