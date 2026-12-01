% M09 - Tren de pulsos a traves de un filtro RC (Sesion 4, Ej. 1)
% H(w) = 1/(1 + j w/w0);  c'_n = c_n * H(w_n)
% Salida: g(t) = c'_0/T + (2/T) sum |c'_n| cos(w_n t + angle(c'_n))
clear; clc; close all;
V = 2.5; tau = 1; T = 5; N = 50;
t = -10:T/1000:10;
[w, c, f] = serie_pulsos(V, tau, T, N, t);
w0s = [4*pi/6, 4*pi, 100*pi];

for k = 1:length(w0s)
    H  = 1 ./ (1 + 1j*w/w0s(k));
    cs = c .* H;                                  % coeficientes de salida
    g  = cs(1)/T * ones(size(t));
    for m = 2:N+1
        g = g + (2/T)*abs(cs(m))*cos(w(m)*t + angle(cs(m)));
    end
    g = real(g);
    figure;
    subplot(2,2,1); plot(w, abs(H)); grid on; title(sprintf('|H|, w0 = %.3f', w0s(k)));
    subplot(2,2,2); plot(w, angle(H)); grid on; title('fase de H');
    subplot(2,2,3); stem(w, abs(c)); hold on; stem(w, abs(cs), 'r'); grid on;
    title('|c_n| entrada (azul) y salida (rojo)');
    subplot(2,2,4); plot(t, f, t, g); grid on; legend('entrada', 'salida');
    title('Tiempo');
end
fprintf('AB de la senal = 2*pi/tau = %.2f rad/s\n', 2*pi/tau);
fprintf('w0 = %.2f -> mucha distorsion (AB sistema << AB senal)\n', w0s(1));
fprintf('w0 = %.2f -> se parece a la entrada (AB sistema ~ 2 AB senal)\n', w0s(2));
fprintf('w0 = %.2f -> casi sin distorsion (AB sistema >> AB senal)\n', w0s(3));
