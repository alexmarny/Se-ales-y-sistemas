% M08 - Transformada inversa: de F(w) a f(t) (Sesion 3, Ej. 2)
% Usa las funciones del temario: espectro.m e inv_espectro.m (carpeta Sesion3)
clear; clc; close all;
V = 5; tau = 1;

% 1) Vector de frecuencias: inv_espectro necesita el MISMO w que da espectro.
%    Para obtenerlo, se pasa por espectro cualquier senal con el t deseado.
t = -40:0.01:40;                 % ventana de 80 s, paso 0.01 s
L = t(end) - t(1);               % no periodica -> P = duracion de la ventana
[w, ~] = espectro(t, zeros(size(t)), L);

% 2) F(w) = V*tau*sinc(w*tau/2) en ese vector w (cuidado con w = 0)
x = w*tau/2;
s = ones(size(x));
s(x ~= 0) = sin(x(x ~= 0)) ./ x(x ~= 0);
F = V*tau*s;

% 3) Transformada inversa con la funcion del profesor
[t2, f] = inv_espectro(w, F, L);

% 4) Graficas
figure;
subplot(2,1,1);
plot(w, F); grid on; xlim([-30 30]);
title('F(\omega) = 5 sinc(\omega/2)');
xlabel('\omega (rad/s)'); ylabel('F(\omega)');

subplot(2,1,2);
plot(t2, f); grid on; xlim([-3 3]);
title('Inversa: pulso de altura V = 5 y ancho \tau = 1');
xlabel('t (s)'); ylabel('f(t)');

% 5) Comprobaciones
Ts = t2(2) - t2(1);
[~, i0] = min(abs(t2));          % muestra mas cercana a t = 0
[~, i1] = min(abs(t2 - 1));      % muestra mas cercana a t = 1 (fuera del pulso)
fprintf('f(0) = %.3f (V = %g)\n', f(i0), V);
fprintf('f(1) = %.3f (fuera del pulso, ~0)\n', f(i1));
fprintf('Ancho a media altura = %.3f s (tau = %g)\n', sum(f > V/2)*Ts, tau);
