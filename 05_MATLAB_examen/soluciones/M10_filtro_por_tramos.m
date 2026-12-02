% M10 - Teorema de respuesta lineal armonico a armonico (Sist. Basicos Ej. 4)
% x(t) = cos(2 pi t) + 0.5 sin(6 pi t)
% |H| = 0.5 si |w|<4pi ; 0.2 si 4pi<=|w|<=8pi ; 0 si |w|>8pi ; fase = -w/4
clear; clc; close all;
modH  = @(w) 0.5*(abs(w) < 4*pi) + 0.2*(abs(w) >= 4*pi & abs(w) <= 8*pi);
faseH = @(w) -w/4;

t = 0:0.001:3;
x = cos(2*pi*t) + 0.5*sin(6*pi*t);
% Cada armonico: amplitud * |H(w)| y fase + theta(w)
y = modH(2*pi)*cos(2*pi*t + faseH(2*pi)) + 0.5*modH(6*pi)*sin(6*pi*t + faseH(6*pi));

figure;
subplot(2,1,1); wv = linspace(-10*pi, 10*pi, 2001);
plot(wv, modH(wv)); hold on; plot(wv, faseH(wv)/10, '--'); grid on;
legend('|H|', 'fase/10'); title('Sistema'); xlabel('\omega');
subplot(2,1,2); plot(t, x, t, y); grid on; legend('x(t)', 'y(t)');
title('Hay distorsion de atenuacion (0.5 y 0.2), pero no de fase (fase lineal)');

y_esperada = 0.5*sin(2*pi*t) + 0.1*cos(6*pi*t);    % simplificada a mano
fprintf('Error frente a 0.5 sin(2 pi t) + 0.1 cos(6 pi t): %.2e\n', max(abs(y - y_esperada)));
fprintf('AB del sistema = 8*pi rad/s; retardo t0 = 1/4 s\n');
