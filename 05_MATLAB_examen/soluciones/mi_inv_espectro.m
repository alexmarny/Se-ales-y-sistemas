function f = mi_inv_espectro(w, F, t)
% MI_INV_ESPECTRO  Transformada inversa numerica:
%   f(t) = 1/(2 pi) * integral F(w) e^{j w t} dw
f = zeros(size(t));
for k = 1:length(t)
    f(k) = trapz(w, F .* exp(1j*w*t(k))) / (2*pi);
end
f = real(f);          % la senal original es real
end
