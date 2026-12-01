% M06 - Efecto de un desplazamiento temporal t0 (Sesion 2 e-f / Sesion 3 1d)
% Forma compleja: f(t) = (1/T) sum_{n=-N}^{N} c_n e^{j wn t}
% Desplazar t0 -> c_n * e^{-j wn t0}: cambia la FASE, no el MODULO.
clear; clc; close all;
V = 4; tau = 1; T = 4; N = 100; t0 = 1;
t = -6:T/1000:6;
n = -N:N;
w = 2*pi*n/T;
x = w*tau/2; s = ones(size(x)); s(x~=0) = sin(x(x~=0))./x(x~=0);
c  = V*tau*s;                    % sin desplazar
cd = c .* exp(-1j*w*t0);         % desplazado t0 (retrasado)

f  = real((1/T) * (c  * exp(1j*w.'*t)));   % suma vectorizada
fd = real((1/T) * (cd * exp(1j*w.'*t)));

figure;
subplot(3,1,1); plot(t, f, t, fd); grid on; legend('original', 'retrasada t0');
title('Senal en el tiempo');
subplot(3,1,2); stem(w, abs(c)); hold on; stem(w, abs(cd), 'r--'); grid on;
title('|c_n|: identico en los dos casos'); xlim([-8*pi 8*pi]);
subplot(3,1,3); stem(w, angle(c)); hold on; stem(w, angle(cd), 'r'); grid on;
title('Fase: cambia con el desplazamiento'); xlim([-8*pi 8*pi]); xlabel('\omega (rad/s)');
fprintf('max diferencia de modulos = %g\n', max(abs(abs(c) - abs(cd))));
% Como cd es complejo (ni real ni imaginario puro) NO se puede dibujar el
% "espectro en frecuencia" en una sola grafica: hacen falta modulo y fase.
