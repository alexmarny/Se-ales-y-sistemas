function [w, coef, f] = serie_pulsos(V, tau, T, N, t)
% SERIE_PULSOS  Serie de Fourier de un tren de pulsos rectangulares centrado.
%   [w, coef, f] = serie_pulsos(V, tau, T, N, t)
%   w(n+1), coef(n+1): frecuencia y coeficiente del armonico n (n = 0..N)
%   f: suma de la serie con N armonicos en los instantes t
n = 0:N;
w = 2*pi*n/T;                          % w_n = 2*pi*n/T
x = w*tau/2;
s = ones(size(x));                     % sinc(0) = 1
s(x ~= 0) = sin(x(x ~= 0)) ./ x(x ~= 0);
coef = V*tau*s;                        % c_n = V*tau*sin(x)/x
f = coef(1)/T * ones(size(t));         % continua
for k = 2:N+1
    f = f + (2/T)*coef(k)*cos(w(k)*t);
end
end
