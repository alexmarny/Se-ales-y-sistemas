% M12 - Muestreo por encima y por debajo de Nyquist (Sesion 5 / Ej. muestreo)
% f(t) = 10 + 8 sin(4 pi t) + 3 cos(8 pi t) -> B = 4 Hz, fN = 8 Hz
clear; clc; close all;
f = @(t) 10 + 8*sin(4*pi*t) + 3*cos(8*pi*t);
tc = 0:1e-3:2;
fss = [10 5];                                % bien y mal muestreada
figure;
for k = 1:2
    fs = fss(k); Ts = 1/fs;
    n = -200:200; tn = n*Ts;                 % muchas muestras para la interpolacion
    xn = f(tn);
    % Reconstruccion ideal (filtro paso bajo): suma de sincs
    xr = zeros(size(tc));
    for i = 1:length(n)
        arg = pi*(tc - tn(i))/Ts;
        s = ones(size(arg)); s(arg~=0) = sin(arg(arg~=0))./arg(arg~=0);
        xr = xr + xn(i)*s;
    end
    subplot(2,1,k); plot(tc, f(tc), tc, xr, '--'); hold on;
    stem(tn(tn>=0 & tn<=2), xn(tn>=0 & tn<=2)); grid on;
    title(sprintf('fs = %g Hz (Nyquist = 8 Hz)', fs)); legend('original', 'reconstruida');
    fprintf('fs = %2g Hz: error maximo de reconstruccion = %.3f\n', fs, max(abs(xr - f(tc))));
end
fprintf('Primeras muestras a 8 Hz: '); fprintf('%g  ', f((0:2)/8)); fprintf('(13, 15, 13)\n');
