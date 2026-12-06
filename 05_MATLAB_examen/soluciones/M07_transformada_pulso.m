% M07 - Integral de Fourier de un pulso rectangular (Sesion 3)
% Con la funcion del profesor espectro() (temario) y, como extra, con trapz (fuera del temario)
% frente a la analitica F(w) = V*tau*sin(w tau/2)/(w tau/2)
% Necesita espectro.m (03_Practicas_MATLAB/codigo_practicas/Sesion3) y mi_espectro.m
clear; clc; close all;
V = 5; tau = 1;
t = -40:0.005:40;
f = V * (abs(t) <= tau/2);              % pulso: V dentro, 0 fuera
w = linspace(-6*pi, 6*pi, 1201);

% Forma del temario: espectro(t, f, P), con P = duracion de la ventana (senal no periodica)
ts = -10:0.01:10; fs = V*(abs(ts) <= tau/2);
[we, Fe] = espectro(ts, fs, ts(end)-ts(1));

% Extra (fuera del temario): la integral con trapz en cada w
F_num = mi_espectro(t, f, w);           % F(w) = integral f(t) e^{-jwt} dt
x = w*tau/2; s = ones(size(x)); s(x~=0) = sin(x(x~=0))./x(x~=0);
F_an = V*tau*s;

figure;
plot(we, abs(Fe), 'g', w, real(F_num), 'b', w, F_an, 'r--'); grid on; xlim([-6*pi 6*pi]);
legend('espectro()', 'trapz', 'analitica'); xlabel('\omega (rad/s)'); ylabel('F(\omega)');
title('Pulso rectangular: espectro continuo (sinc)');
fprintf('Error maximo numerica-analitica = %.2e\n', max(abs(F_num - F_an)));
fprintf('F(0) = %g = area del pulso V*tau\n', F_an(w==0));
fprintf('AB = 2*pi/tau = %.4f rad/s (%g Hz)\n', 2*pi/tau, 1/tau);
% Pulso de 0.3 s: F(w) = 5*0.3*sin(0.15 w)/(0.15 w) -> AB = 2*pi/0.3 (mayor)
