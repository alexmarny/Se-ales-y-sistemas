% M01 - Basicos de MATLAB (Sesion 1)
% Complejos, vectores, operaciones elemento a elemento.
clear; clc;

z = 3 + 4j;                       % numero complejo (tambien vale 3+4i)
fprintf('z = %g %+gj\n', real(z), imag(z));
fprintf('|z| = %g, fase = %g rad (%g grados)\n', abs(z), angle(z), angle(z)*180/pi);

w = 2*exp(1j*pi/3);               % forma polar -> binomica automatica
fprintf('2e^{j pi/3} = %g %+gj\n', real(w), imag(w));

fprintf('e^{2 pi j} = %g %+gj (deberia ser 1)\n', real(exp(2j*pi)), imag(exp(2j*pi)));
fprintf('fase de -3 = %g (pi), fase de -2j = %g (-pi/2)\n', angle(-3), angle(-2j));
fprintf('log10(1e-5) = %g, log2(64) = %g, sqrt(3^2+4^2) = %g\n', log10(1e-5), log2(64), sqrt(3^2+4^2));

% Vectores y rangos
t = 0:0.1:0.9;                    % inicio:paso:fin
v = [1 2 3 4];  z2 = [5 6 7 8];
disp('v.*z2 ='); disp(v.*z2);     % producto elemento a elemento
disp('v./z2 ='); disp(v./z2);
disp('v.^2 =');  disp(v.^2);
[nf, nc] = size(t);               % filas y columnas
fprintf('t tiene %d fila(s) y %d columnas; length(t) = %d\n', nf, nc, length(t));

% Bucle for y comparacion con la funcion propia
x = zeros(1,10);
for k = 1:10
    x(k) = k;
end
disp('x ='); disp(x);
fprintf('producto_vector(v) = %g, prod(v) = %g\n', producto_vector(v), prod(v));
