function F = mi_espectro(t, f, w)
% MI_ESPECTRO  Integral de Fourier numerica: F(w) = integral f(t) e^{-j w t} dt
%   F = mi_espectro(t, f, w)   (t, f: vectores de la senal; w: frecuencias)
% Version propia para practicar. En las practicas se usa la funcion oficial
% "espectro" de la asignatura, que puede tener otra sintaxis.
F = zeros(size(w));
for k = 1:length(w)
    F(k) = trapz(t, f .* exp(-1j*w(k)*t));
end
end
