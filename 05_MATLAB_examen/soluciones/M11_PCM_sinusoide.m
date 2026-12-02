% M11 - PCM de x(t) = 10 sin(20 pi t), paso 0.5 V (Ejercicios PCM (I), Ej. 2)
clear; clc; close all;
A = 10; f0 = 10;                      % 20*pi = 2*pi*f0 -> f0 = 10 Hz
B  = f0;  fN = 2*B;  fs = 1.25*fN;  Ts = 1/fs;
delta = 0.5; vmin = -A; vmax = A;
M = round((vmax - vmin)/delta) + 1;   % 41 niveles
m = ceil(log2(M));                    % bits por exceso: 2^6 = 64 >= 41
fprintf('B = %g Hz, fN = %g Hz, fs = %g Hz, Ts = %g s\n', B, fN, fs, Ts);
fprintf('M = %d niveles -> m = %d bits (%d niveles disponibles)\n', M, m, 2^m);

tc = 0:1e-4:0.3;  xc = A*sin(2*pi*f0*tc);            % senal "continua"
ts = 0:Ts:0.3;    xs = A*sin(2*pi*f0*ts);            % muestreo
idx = round((xs - vmin)/delta);                      % nivel (0 = -10 V)
xq  = vmin + idx*delta;                              % cuantizada
cod = dec2bin(idx, m);                               % codigo binario

for k = 1:3
    fprintf('t = %.2f s: x = %8.4f -> q = %5.1f -> nivel %2d -> %s\n', ...
            ts(k), xs(k), xq(k), idx(k), cod(k,:));
end
fprintf('Duracion de cada bit: tau = Ts/m = %.4f s\n', Ts/m);

figure;
plot(tc, xc); hold on; grid on;
stem(ts, xs, 'filled');
stairs(ts, xq, 'r');
legend('x(t)', 'muestras', 'cuantizada (retenida)');
xlabel('t (s)'); title('PCM: muestreo y cuantizacion');
