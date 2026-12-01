% M04 - Espectro en amplitud del tren de pulsos para varios T (Sesion 2, Ej. 3)
clear; clc; close all;
V = 4; tau = 1; N = 50; t = 0;          % t no importa: solo queremos coeficientes
Ts = [2 5 20];
figure; hold on; grid on;
for k = 1:length(Ts)
    [w, coef] = serie_pulsos(V, tau, Ts(k), N, t);
    stem(w, abs(coef));
end
wab = 2*pi/tau;                          % ancho de banda (primer cero)
yl = ylim; plot([wab wab], yl, 'k--');
legend('T = 2', 'T = 5', 'T = 20', 'w_{AB} = 2\pi/\tau');
xlabel('\omega (rad/s)'); ylabel('|c_n|'); xlim([0 4*wab]);
title('Al aumentar T los armonicos se juntan; la envolvente (sinc) no cambia');
fprintf('AB = 2*pi/tau = %.4f rad/s = %g Hz (no depende de T)\n', wab, 1/tau);
fprintf('Separacion entre armonicos 2*pi/T: '); fprintf('%.3f  ', 2*pi./Ts); fprintf('\n');
fprintf('c0 = V*tau = %g en los tres casos\n', V*tau);
