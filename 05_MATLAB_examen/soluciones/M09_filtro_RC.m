% M09 - Tren de pulsos a traves de una red RC (Sesion 4, Ej. 1)
% Usa las funciones de la practica (carpeta Sesion4):
%   rectangular_c, espectro, redRC, inv_espectro
% Esquema: señal -> espectro -> G = F.*H -> inv_espectro -> señal de salida
clear; clc; close all;
V = 2.5; tau = 1; T = 5; m = 50;

% a) Tren de pulsos de -30 a 30 s con 50 armonicos, centrado (t0 = 0)
[t, y] = rectangular_c(V, tau, T, -30, 30, m, 0);
y = real(y);                        % rectangular_c devuelve y compleja

% b) Espectro del tren: P = T (la señal es periodica)
[w, F1] = espectro(t, y, T);

w0s = [4*pi/6, 4*pi, 100*pi];       % los tres RC
nombres = {'4\pi/6', '4\pi', '100\pi'};

for k = 1:length(w0s)
    % c) Funcion de transferencia del RC en las frecuencias de espectro
    H = redRC(w, w0s(k));           % = 1./(1 + j*w/w0)

    % d) G = F.*H (producto frecuencia a frecuencia)
    G = F1 .* H;

    % e) Vuelta al tiempo con el mismo w y el mismo P
    [t2, g] = inv_espectro(w, G, T);

    figure;
    subplot(2,2,1);
    plot(w, abs(H)); grid on; xlim([-40 40]); ylim([0 1.1]);
    title(['|H(\omega)|, \omega_0 = ' nombres{k}]);
    xlabel('\omega (rad/s)'); ylabel('|H|');

    subplot(2,2,2);
    plot(w, angle(H)); grid on; xlim([-40 40]);
    title('Fase de H(\omega)');
    xlabel('\omega (rad/s)'); ylabel('\theta (rad)');

    subplot(2,2,3);
    plot(w, abs(F1), 'b', w, abs(G), 'r'); grid on; xlim([-40 40]);
    title('Espectro en amplitud: entrada y salida');
    xlabel('\omega (rad/s)'); ylabel('|F|, |G|');
    legend('|F_1| entrada', '|G| salida');

    subplot(2,2,4);
    plot(t, y, 'b', t2, g, 'r'); grid on; xlim([-10 10]);
    title('Señales en el tiempo');
    xlabel('t (s)'); ylabel('amplitud');
    legend('entrada', 'salida');

    % Comprobacion numerica: altura del pulso central a la salida.
    % Es aproximada: con el paso pi/60 de rectangular_c, la ventana no es un
    % numero entero de periodos y espectro no cae justo en los armonicos.
    % (Con c'n = cn*H(wn) sale g(0) = 1.62, 2.49 y 2.45 para los tres RC.)
    [~, i0] = min(abs(t2));
    fprintf('w0 = %7.2f rad/s: |H| en w = 2*pi/tau = %.3f, salida en t = 0: %.3f (entrada %.1f)\n', ...
            w0s(k), abs(1/(1 + 1j*(2*pi/tau)/w0s(k))), g(i0), V);
end
fprintf('AB de la señal = 2*pi/tau = %.2f rad/s\n', 2*pi/tau);
% w0 = 4*pi/6 (2.1)  < AB señal: mucha distorsion (casi solo pasan continua y 1er armonico)
% w0 = 4*pi   (12.6) ~ 2 AB:     algo de distorsion (bordes redondeados)
% w0 = 100*pi (314)  >> AB:      casi sin distorsion (replica de la entrada)
