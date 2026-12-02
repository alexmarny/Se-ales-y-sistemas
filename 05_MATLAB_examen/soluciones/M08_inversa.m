% M08 - Transformada inversa: de F(w) a f(t) (Sesion 3, Ej. 2)
clear; clc; close all;
V = 5; tau = 1;
w = linspace(-200, 200, 40001);            % rango de w amplio = mejor reconstruccion
x = w*tau/2; s = ones(size(x)); s(x~=0) = sin(x(x~=0))./x(x~=0);
F = V*tau*s;                                % pulso rectangular
t = -3:0.01:3;
f = mi_inv_espectro(w, F, t);
figure; plot(t, f); grid on;
title('Inversa de V\tau sinc(\omega\tau/2): pulso de altura V y ancho \tau');
xlabel('t (s)');
fprintf('f(0) = %.3f (V = %g); f(1) = %.3f (fuera del pulso, ~0)\n', f(t==0), V, f(abs(t-1)<1e-9));
