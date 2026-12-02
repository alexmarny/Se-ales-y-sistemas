% M05 - Tren de pulsos triangulares (Sesion 2, Ej. 4)
% c_n = V*tau*(sin(wn*tau/2)/(wn*tau/2))^2   (base del triangulo = 2*tau)
clear; clc; close all;
V = 5; tau = 2; T = 5;
t = -10:T/1000:10;
Ns = [5 10 50];
figure;
for k = 1:length(Ns)
    n = 0:Ns(k);
    w = 2*pi*n/T;
    x = w*tau/2;
    s = ones(size(x)); s(x~=0) = sin(x(x~=0))./x(x~=0);
    coef = V*tau*s.^2;                       % sinc al cuadrado
    f = coef(1)/T*ones(size(t));
    for m = 2:length(n)
        f = f + (2/T)*coef(m)*cos(w(m)*t);
    end
    subplot(3,1,k); plot(t, f); grid on;
    title(sprintf('Tren triangular, %d armonicos', Ns(k)));
end
xlabel('t (s)');
% Converge mucho mas rapido que el rectangular: los coeficientes caen
% como 1/n^2 (la senal no tiene saltos).
