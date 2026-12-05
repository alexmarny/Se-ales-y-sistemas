% Sesión 3: espectros e integral de Fourier
% Necesita en el path: rectangular_c.m, espectro.m, inv_espectro.m (carpeta Sesion3)

% Datos del ejercicio
V   = 5;    % amplitud de los pulsos
tau = 1;    % ancho de los pulsos
T   = 8;    % periodo del tren
m   = 50;   % número de armónicos

%% ======================== EJERCICIO 1 ========================

%1a: generar el tren rectangular
[t,y,wc,coef] = rectangular_c(V,tau,T,-40,40,m,0);
y = real(y);
figure;
plot(t,y,'b'); grid on;
title('1a) Tren de pulsos rectangulares (T=8, V=5, \tau=1, 50 armónicos)');
xlabel('t (s)'); ylabel('y(t)');
%1b: obtener F1 y el vector de frecuencias
[w,F1] = espectro(t,y,T);   % CORREGIDO: faltaba esta línea (w y F1 no existían)
h1b = figure;
plot(w,real(F1),'b'); hold on;
stem(wc,real(coef),'r');
grid on; xlim([-20 20]);
xlabel('\omega (rad/s)'); ylabel('Amplitud');
title('1b) Espectro del tren: espectro() vs coef de rectangular\_c');
legend('F1 (espectro)','coef (rectangular\_c)');
%1c: calcular F2 sobre las mismas frecuencias
%calcular F2 para cadda frecuencia
for k = 1:length(w)
    z = w(k)*tau/2;
    if z == 0
        F2(k) = V*tau;
    else
        F2(k) = V*tau*sin(z)/z;
    end
end

figure(h1b); hold on;
plot(w,F2,'k','LineWidth',1.2);
title('1b-1c) Espectros del tren (discretos) y del pulso único (continuo)');
legend('F1 (espectro)','coef (rectangular\_c)','F2 (pulso único)');

% Ancho de banda: primer cero de cada espectro para w > 0
iz  = find(w > 0 & F2 <= 0, 1);
BW2 = w(iz);
nz  = find(wc > 0 & abs(real(coef)) < 1e-6, 1);
BW1 = wc(nz);
fprintf('--- Ejercicio 1c ---\n');
fprintf('Ancho de banda pulso único (gráfica): %.3f rad/s\n', BW2);
fprintf('Ancho de banda tren (primer armónico nulo, n=%d): %.3f rad/s\n', round(wc(nz)*T/(2*pi)), BW1);
fprintf('Ancho de banda analítico 2*pi/tau:    %.3f rad/s\n', 2*pi/tau);

% Componente de continua
i0 = floor(length(w)/2) + 1;   % posición de la frecuencia 0 tras fftshift
fprintf('Valor en w=0: coef = %.3f, F1 = %.3f, F2 = %.3f\n', ...
        real(coef(wc==0)), real(F1(i0)), V*tau);
fprintf('c0 del tren (valor medio) = coef(0)/T = %.4f\n', real(coef(wc==0))/T);

%% ======================== EJERCICIO 2 ========================

[t1,y1] = inv_espectro(w,F1,T);
%inv_espectro aplica fftshifht a la señal recuperada, frec 0
%Para comparar con las muestras originales, deshacemos ese orden:
y1 = ifftshift(y1);
t1 = t;
%F2 es el espectro analitico de un pulso centrado, no la FFT de y.
%Para ese caso se conserva el entrado que hace inv_espectro.
L = t(end)-t(1);
[t2,y2] = inv_espectro(w,F2,L);
figure;
subplot(2,1,1);
plot(t,y,'k--',t1,y1,'b'); grid on;
title('2) Transformada inversa de F_1(\omega): tren de pulsos');
xlabel('t (s)'); ylabel('y_1(t)');
legend('original','inv\_espectro(F1)');

subplot(2,1,2);
plot(t2,y2,'b'); grid on; xlim([-10 10]);
title('2) Transformada inversa de F_2(\omega): pulso único');
xlabel('t (s)'); ylabel('y_2(t)');

%valor de amplitrud y duracion
Ts1 = t1(2)-t1(1);
Ts2 = t2(2)-t2(1);
fprintf('--- Ejercicio 2 ---\n');
fprintf('Error máximo entre y e y1: %.2e\n', max(abs(y - y1)));
fprintf('Tren:  amplitud en t=0 = %.3f, ancho a media altura = %.3f s\n', ...
        interp1(t1,y1,0), sum(y1(abs(t1) < T/2) > V/2)*Ts1);
fprintf('Pulso: amplitud en t=0 = %.3f, ancho a media altura = %.3f s\n', ...
        interp1(t2,y2,0), sum(y2 > V/2)*Ts2);

%% ======================== EJERCICIO 3 ========================

% Datos del ejercicio (V = 5 y tau = 1 como antes)
Tp = 80;    % periodo grande -> un único pulso en [-40,40] (no periódico)
Tt = 10;    % periodo del tren de pulsos triangulares
m3 = 400;   % número de armónicos

%% 3a: pulso triangular único y tren de pulsos triangulares (centrados en t=0)
[tp,yp] = triangular_local(V,tau,Tp,-40,40,m3,0);
yp = real(yp);
[wp,Fp] = espectro(tp,yp,Tp);

[tt,yt] = triangular_local(V,tau,Tt,-40,40,m3,0);
yt = real(yt);
[wt,Ft] = espectro(tt,yt,Tt);

figure;
subplot(2,2,1);
plot(tp,yp,'b'); grid on;
title('3) Pulso triangular único (T=80)');
xlabel('t (s)'); ylabel('y(t)');

subplot(2,2,2);
plot(wp,abs(Fp),'b'); grid on; xlim([-30 30]);
title('Espectro de amplitud del pulso único');
xlabel('\omega (rad/s)'); ylabel('|F|');

subplot(2,2,3);
plot(tt,yt,'b'); grid on;
title('3) Tren de pulsos triangulares (T=10)');
xlabel('t (s)'); ylabel('y(t)');

subplot(2,2,4);
plot(wt,abs(Ft),'b'); hold on;
plot(wp,abs(Fp),'k--');
grid on; xlim([-30 30]);
title('Espectro de amplitud del tren');
xlabel('\omega (rad/s)'); ylabel('|F|');
legend('|F| tren','|F| pulso único (envolvente)');

% --- Comprobaciones numéricas para las preguntas ---
i0p = floor(length(wp)/2) + 1;   % posición de la frecuencia 0 tras fftshift
i0t = floor(length(wt)/2) + 1;
fprintf('--- Ejercicio 3 ---\n');
fprintf('Valor en w=0: pulso = %.3f, tren = %.3f (analítico V*tau = %.3f)\n', ...
        abs(Fp(i0p)), abs(Ft(i0t)), V*tau);
fprintf('Máxima parte imaginaria relativa: pulso = %.2e, tren = %.2e\n', ...
        max(abs(imag(Fp)))/max(abs(Fp)), max(abs(imag(Ft)))/max(abs(Ft)));

%% 3b: pulso y tren desplazados respecto a t=0 (t0 = 2)
t0 = 2;
[tpd,ypd] = triangular_local(V,tau,Tp,-40,40,m3,t0);
ypd = real(ypd);
[wpd,Fpd] = espectro(tpd,ypd,Tp);

[ttd,ytd] = triangular_local(V,tau,Tt,-40,40,m3,t0);
ytd = real(ytd);
[wtd,Ftd] = espectro(ttd,ytd,Tt);

figure;
subplot(2,2,1);
plot(tpd,ypd,'b'); grid on;
title('3b) Pulso triangular único retrasado t_0 = 2');
xlabel('t (s)'); ylabel('y(t)');

subplot(2,2,2);
plot(wpd,abs(Fpd),'b'); hold on;
plot(wp,abs(Fp),'k--');
grid on; xlim([-30 30]);
title('Espectro de amplitud del pulso único');
xlabel('\omega (rad/s)'); ylabel('|F|');
legend('t_0 = 2','t_0 = 0');

subplot(2,2,3);
plot(ttd,ytd,'b'); grid on;
title('3b) Tren de pulsos triangulares retrasado t_0 = 2');
xlabel('t (s)'); ylabel('y(t)');

subplot(2,2,4);
plot(wtd,abs(Ftd),'b'); hold on;
plot(wt,abs(Ft),'k--');
grid on; xlim([-30 30]);
title('Espectro de amplitud del tren');
xlabel('\omega (rad/s)'); ylabel('|F|');
legend('t_0 = 2','t_0 = 0');

fprintf('Diferencia máxima de |F| (t0=2 vs t0=0): pulso = %.2e, tren = %.2e\n', ...
        max(abs(abs(Fpd)-abs(Fp))), max(abs(abs(Ftd)-abs(Ft))));

%% 3c: influencia de tau en el ancho de banda (pulso no periódico)
taus = [0.5 1 2 4];

figure;
for k = 1:length(taus)
    [tk,yk] = triangular_local(V,taus(k),Tp,-40,40,m3,0);
    yk = real(yk);
    [wk,Fk] = espectro(tk,yk,Tp);

    subplot(2,1,1); hold on;
    plot(tk,yk);
    subplot(2,1,2); hold on;
    plot(wk,abs(Fk));

    % Ancho de banda: primer mínimo de |F| para w > 0
    Fpos = abs(Fk(wk > 0));
    wpos = wk(wk > 0);
    iz = find(Fpos(2:end-1) < Fpos(1:end-2) & Fpos(2:end-1) < Fpos(3:end), 1) + 1;
    fprintf('tau = %.1f: ancho de banda (gráfica) = %6.3f rad/s, analítico 2*pi/tau = %6.3f rad/s\n', ...
            taus(k), wpos(iz), 2*pi/taus(k));
end

subplot(2,1,1);
grid on; xlim([-5 5]);
title('3c) Pulsos triangulares con distintos \tau');
xlabel('t (s)'); ylabel('y(t)');
legend('\tau = 0.5','\tau = 1','\tau = 2','\tau = 4');

subplot(2,1,2);
grid on; xlim([-30 30]);
title('Espectros de amplitud');
xlabel('\omega (rad/s)'); ylabel('|F|');
legend('\tau = 0.5','\tau = 1','\tau = 2','\tau = 4');

%% Funcion local del ejercicio 3 (forma parte de este mismo archivo)
function [t,y,w,coef] = triangular_local(V,tau,T,tmin,tmax,m,t0)
% Serie triangular: q_n=V*tau*(sin(z)/z)^2; z=w_n*tau/2.
% tau es semiancho. coef=T*C_n, igual escala que rectangular_c.
% Se muestrea suficientemente fino para los 400 armonicos.
hmax = min(pi/60,T/(20*m));
M = ceil((tmax-tmin)/hmax);
h = (tmax-tmin)/M;
t = tmin+(0:M-1)*h;
n = -m:m;
w = 2*pi*n/T;
z = w*tau/2;
s = ones(size(z));
ind = (z~=0);
s(ind) = sin(z(ind))./z(ind);
coef = V*tau*s.^2.*exp(-1i*w*t0);
y = (V*tau/T)*ones(size(t));
for npos=1:m
    j = m+1+npos;
    y = y+(2/T)*real(coef(j)*exp(1i*w(j)*t));
end
end
