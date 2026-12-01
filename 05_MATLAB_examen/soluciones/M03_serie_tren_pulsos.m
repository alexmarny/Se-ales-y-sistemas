% M03 - Serie de Fourier de un tren de pulsos rectangulares (Sesion 2, Ej. 2)
% Convencion del curso:
%   c_n = V*tau*sin(wn*tau/2)/(wn*tau/2)
%   f(t) = c0/T + (2/T) * sum_{n>=1} c_n cos(wn t)
clear; clc; close all;
V = 4; tau = 1; T = 2;
t = -5:T/1000:5;
Ns = [5 15 50 400];

figure;
for k = 1:length(Ns)
    [w, coef, f] = serie_pulsos(V, tau, T, Ns(k), t);
    subplot(2,2,k); plot(t, f); grid on;
    title(sprintf('%d armonicos', Ns(k))); xlabel('t (s)');
end
% Con mas armonicos la aproximacion mejora; en los saltos queda un
% sobreimpulso (fenomeno de Gibbs) que no desaparece.

% Primeros coeficientes (coef(1) es c0: MATLAB empieza en el indice 1)
[w, coef] = serie_pulsos(V, tau, T, 4, t);
for n = 0:4
    fprintf('c_%d = %8.4f   (w = %6.3f rad/s)\n', n, coef(n+1), w(n+1));
end
fprintf('c0 = V*tau = %g -> nivel de continua c0/T = %g\n', coef(1), coef(1)/T);
fprintf('T/tau = %g -> se anulan los armonicos multiplos de %g\n', T/tau, T/tau);
