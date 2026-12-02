% M02 - Senal suma de senoides (Sesion 2, Ej. 1)
% f(t) = 1 + A1 sin(w1 t) + A2 cos(2 w1 t + theta), entre 0 y 5 s
clear; clc; close all;
A1 = 1; A2 = 1/2; w1 = 2*pi; theta = pi/3;
t = 0:0.001:5;                         % paso pequeno = curva suave
f = 1 + A1*sin(w1*t) + A2*cos(2*w1*t + theta);

figure;
subplot(2,1,1); plot(t, f); grid on;
title('f(t) con continua'); xlabel('t (s)'); ylabel('f(t)');
subplot(2,1,2); plot(t, f - 1); grid on;     % quitar la continua: baja 1 unidad
title('f(t) sin continua'); xlabel('t (s)');

% Periodo: el del armonico fundamental, T = 2*pi/w1 = 1 s
T = 2*pi/w1;
fprintf('Periodo T = %g s (2 armonicos: w1 = %g y 2w1 = %g rad/s)\n', T, w1, 2*w1);
fprintf('Valor medio numerico = %.4f (continua = 1)\n', mean(f(t<5)));
