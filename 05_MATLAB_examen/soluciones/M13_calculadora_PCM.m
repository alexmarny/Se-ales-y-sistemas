% M13 - Calculadora de un sistema PCM multiplexado (Ejercicios PCM (I), Ej. 1 y 3)
clear; clc;
% ---- Datos (Ej. 3): 3 senales de 5, 10 y 20 kHz, 32 niveles ----
B   = [5e3 10e3 20e3];
M   = 32;
nEst = [2 4];                      % binario y cuaternario
fN = 2*max(B);  Ts = 1/fN;  N = length(B);
fprintf('fN = %g kHz, Ts = %g us\n', fN/1e3, Ts*1e6);
for n = nEst
    m   = ceil(log(M)/log(n) - 1e-12);    % simbolos por muestra (por exceso)
    tau = Ts/(m*N);                       % duracion de cada simbolo
    C   = log2(n)/tau;                    % bps
    W   = C/(2*log2(n));                  % canal ideal (Nyquist)
    fprintf('n = %d: m = %d, tau = %.4f us, C = %g kbps, W = %g kHz\n', ...
            n, m, tau*1e6, C/1e3, W/1e3);
end
% Resultado esperado: binario 600 kbps / 300 kHz; cuaternario 720 kbps / 180 kHz
