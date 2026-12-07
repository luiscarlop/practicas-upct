%% Practica 3. Filtrado Adaptativo
%En esta practica se diseñaran y analizaran diferentes modelos de filtrado lineal
%de secuencias defuinidas en el espacio temporal discreto. Para ello se implementaran
%filtros lineales tipo FIR de diferentes caracteristicas, basados en el modelo 
%optimo de Wiener, para la cancelacion de distorsion y eliminacion de ruido añadido 
%a una señal deseada, asi como la estimacion del error producido en cada caso.
clear all;
close all;
clc;

format short g

%% 1. Generacion de sistemas AR y calculo de matrices de correlacion

N = 800;                        %Numero de muestras
sigma2 = 0.9;                   %Varianza del ruido

v = randn(1, N)*sqrt(sigma2);   %Ruido blanco
v = v - mean(v);                %Ruido blanco centrado en 0

var_v = var(v);                 %Varianza del ruido
mean_v = mean(v);               %Media del ruido

% Plot de v[n]
figure;

subplot(3, 1, 1);
plot(v);
title('Ruido blanco v[n]');
xlabel('n');
ylabel('v[n]');

% Generar con la funcion filter() la señal s[n] sabiendo que el canal de comunicaciones
% se puede modelar como un proceso AR(1) con a_1=0.8

s = filter(1, [1, -0.8], v);    %Señal s[n] tras pasar por el canal de comunicaciones

% Plot de s[n]
subplot(3, 1, 2);
plot(s);
title('Señal s[n] tras pasar por el canal de comunicaciones');
xlabel('n');
ylabel('s[n]');

% Calcular las matrices R_x y el vector r_dx, para una dimension de 2x2, sabiendo que
% la señal de ruido r[n] tiene media cero y varianza 0.6.

r = randn(1, N)*sqrt(0.6);      %Ruido blanco r[n]
r = r - mean(r);                %Ruido blanco centrado en 0

var_r = var(r);                 %Varianza del ruido
mean_r = mean(r);               %Media del ruido

% Plot de r[n]
subplot(3, 1, 3);
plot(r);
title('Ruido blanco r[n]');
xlabel('n');
ylabel('r[n]');

% Señal x[n] = s[n] + r[n]
x = s + r;

% Calcular las matrices de correlacion R_x y el vector r_dx
M = 2;                          %Dimension del filtro de Wiener

Rx = xcorr(x, x, 'unbiased');   %Matriz de correlacion R_x
Rx = Rx(N:N+M-1);               %Matriz de correlacion R_x de dimension MxM
Rx = toeplitz(Rx);              

r_dx = xcorr(x, s, 'unbiased'); %Vector r_dx
r_dx = r_dx(N:N+M-1);           %Vector r_dx de dimension Mx1
r_dx = r_dx';                   %Transpuesta conjugada del vector r_dx

% Representar las ultimas 100 muestras de las señales v[n], s[n] y x[n]
figure;

subplot(3, 1, 1);
plot(v(N-100:N));
title('Ruido blanco v[n] (ultimas 100 muestras)');
xlabel('n');
ylabel('v[n]');

subplot(3, 1, 2);
plot(s(N-100:N));
title('Señal s[n] (ultimas 100 muestras)');
xlabel('n');
ylabel('s[n]');

subplot(3, 1, 3);
plot(x(N-100:N));
title('Señal x[n] (ultimas 100 muestras)');
xlabel('n');
ylabel('x[n]');

% Indicar los coeficientes de los filtros de Wiener obtenidos
W = inv(Rx)*r_dx              %Coeficientes del filtro de Wiener

% Calcular la señal de salida del filtro de Wiener y[n] y representarla frente a s[n]

y = filter(W, 1, x);          %Señal de salida del filtro de Wiener

figure;
plot(s(N-50:N));
hold on;
plot(y(N-50:N));
title('Señal s[n] y señal de salida del filtro de Wiener y[n] (ultimas 50 muestras)');
xlabel('n');
ylabel('s[n], y[n]');
legend('s[n]', 'y[n]');
hold off;

%% 2. Cancelacion de distorsion y filtrado utilizando el modelo de Wiener
% En este caso se considera un sistema como el de la figura anterior en el que se han obtenido
% medidas de la señal x[n], que representa la señal deseada v[n], d[n] = v[n],
% en presencia de ruido r[n] y distorsionada por el canal.

% 2.1 Considerando un filtro de Wiener tipo FIR con M=10 coeficientes, calcular con ayuda 
% de Matlab los coeficientes de dicho filtro que permita recuperar la señal v[n], 
% conociendo los siguientes datos:

    % Se toman 1000 muestras de la señal original v[n] y de la señal x[n] a la salida del canal, sabiendo
    % que se puede modelar como el proceso AR(2) de la forma s[n] = 0.28 s[n-1] - 0.64 s[n-2] + v[n]

    % v[n] señal aleatoria y r[n] ruido con las siguientes caracteristicas:
    % var(v) = 0.9, var(r) = 0.15, media(v) = 0, media(r) = 0

M = 10;             %Dimension del filtro de Wiener

N = 1000;           %Numero de muestras
var_v = 0.9;        %Varianza de la señal v[n]
var_r = 0.15;       %Varianza del ruido r[n]

v = randn(1, N)*sqrt(var_v);    %Señal v[n]
v = v - mean(v);                %Señal v[n] centrada en 0

r = randn(1, N)*sqrt(var_r);    %Ruido r[n]
r = r - mean(r);                %Ruido r[n] centrado en 0

% Repetir el mismo proceso que en el apartado 1 para obtener la señal x[n] y
% los coeficientes del filtro de Wiener

s = filter(1, [1, -0.28, 0.64], v);    %Señal s[n] tras pasar por el canal de comunicaciones

x = s + r;                              %Señal x[n]

Rx = xcorr(x, x, 'unbiased');           %Matriz de correlacion R_x
Rx = Rx(N:N+M-1);                       %Matriz de correlacion R_x de dimension MxM
Rx = toeplitz(Rx);                      %Matriz de correlacion R_x de dimension MxM

r_dx = xcorr(v, x, 'unbiased');         %Vector r_dx
r_dx = r_dx(N:N+M-1);                   %Vector r_dx de dimension Mx1
r_dx = r_dx';                           %Transpuesta conjugada del vector r_dx

W = inv(Rx)*r_dx                       %Coeficientes del filtro de Wiener

% Calcular la señal de salida del filtro de Wiener y[n] y representarla frente a v[n]

y = filter(W, 1, x);                   %Señal de salida del filtro de Wiener

figure;

subplot(3, 1, 1);
plot(v(N-40:N));
title('Señal v[n] (ultimas 40 muestras)');
xlabel('n');
ylabel('v[n]');

subplot(3, 1, 2);
plot(x(N-40:N));
title('Señal x[n] (ultimas 40 muestras)');
xlabel('n');
ylabel('s[n]');

subplot(3, 1, 3);
hold on;
plot(v(N-40:N));
plot(y(N-40:N));
title('Señal v[n] y señal de salida del filtro de Wiener y[n] (ultimas 40 muestras)');
xlabel('n');
ylabel('v[n], y[n]');
legend('v[n]', 'y[n]');
hold off;

% Obtener con Matlab el valor del MMSE a partir de la definicion \epsilon_min = E{e^2[n]}
% como promediando MMSE cometido en cada muestra (error real). Comparar los resultados obtenidos.

error = v - y;                          %Error cometido en cada muestra
MMSE = mean(error.^2)                   
MMSE_teo = var(v) - (W.')*Rx*W          %MMSE a partir de la definicion

% Ejecutar el script anterior para diferentes valores de M y comparar los resultados obtenidos
M = [2, 5, 10, 15];                     %Dimensiones del filtro de Wiener
table_MMSE = zeros(length(M), 6);       %Matriz de MMSE

for i = 1:length(M)
    for j = 1:5
        N = 1000;                           %Numero de muestras
        var_v = 0.9;                        %Varianza de la señal v[n]
        var_r = 0.15;                       %Varianza del ruido r[n]

        v = randn(1, N)*sqrt(var_v);        %Señal v[n]
        v = v - mean(v);                    %Señal v[n] centrada en 0

        r = randn(1, N)*sqrt(var_r);        %Ruido r[n]
        r = r - mean(r);                    %Ruido r[n] centrado en 0

        s = filter(1, [1, -0.28, 0.64], v);    %Señal s[n] tras pasar por el canal de comunicaciones

        x = s + r;                              %Señal x[n]

        Rx = xcorr(x, x, 'unbiased');           %Matriz de correlacion R_x
        Rx = Rx(N:N+M(i)-1);                     %Matriz de correlacion R_x de dimension MxM
        Rx = toeplitz(Rx);                      %Matriz de correlacion R_x de dimension MxM

        r_dx = xcorr(v, x, 'unbiased');         %Vector r_dx
        r_dx = r_dx(N:N+M(i)-1);                 %Vector r_dx de dimension Mx1
        r_dx = r_dx';                           %Transpuesta conjugada del vector r_dx

        W = inv(Rx)*r_dx                       %Coeficientes del filtro de Wiener

        y = filter(W, 1, x);                   %Señal de salida del filtro de Wiener

        error = v - y;                          %Error cometido en cada muestra
        MMSE = mean(error.^2)
        table_MMSE(i, j) = MMSE;                   
    end
    table_MMSE(i, 6) = mean(table_MMSE(i, 1:5));
    
end
table_MMSE

% Considerando ahora que la señal a transmitir es una señal binaria aleatoria, 
% repetir el mismo proceso anterior, dibujando la señal con la ayuda de la funcion stem()
% y analizando el error cometido cuando se regenera la señal.

M = 10;
N = 1000;

v_bin = ones(1, N) .* sign(randn(1, N)-0.5);    %Señal binaria aleatoria

r = randn(1, N)*sqrt(var_r);                    %Ruido r[n]
r = r - mean(r);                                %Ruido r[n] centrado en 0

s = filter(1, [1, -0.28, 0.64], v_bin);        %Señal s[n] tras pasar por el canal de comunicaciones

x = s + r;                                      %Señal x[n]

Rx = xcorr(x, x, 'unbiased');                   %Matriz de correlacion R_x
Rx = Rx(N:N+M-1);                               %Matriz de correlacion R_x de dimension MxM
Rx = toeplitz(Rx);                              %Matriz de correlacion R_x de dimension MxM

r_dx = xcorr(v_bin, x, 'unbiased');             %Vector r_dx
r_dx = r_dx(N:N+M-1);                           %Vector r_dx de dimension Mx1
r_dx = r_dx';                                   %Transpuesta conjugada del vector r_dx

W = inv(Rx)*r_dx                               %Coeficientes del filtro de Wiener

y = filter(W, 1, x);                           %Señal de salida del filtro de Wiener

figure;

subplot(3, 1, 1);
stem(v_bin(N-40:N));
title('Señal binaria v[n] (ultimas 40 muestras)');
xlabel('n');
ylabel('v[n]');
ylim([-1.5, 1.5]);

subplot(3, 1, 2);
stem(x(N-40:N));
title('Señal x[n] (ultimas 40 muestras)');
xlabel('n');
ylabel('s[n]');
ylim([-1.5, 1.5]);

subplot(3, 1, 3);
hold on;
stem(v_bin(N-40:N));
stem(y(N-40:N));
title('Señal binaria v[n] y señal de salida del filtro de Wiener y[n] (ultimas 40 muestras)');
xlabel('n');
ylabel('v[n], y[n]');
legend('v[n]', 'y[n]');
ylim([-1.5, 1.5]);
hold off;

error = v_bin - y;                          %Error cometido en cada muestra
MMSE = mean(error.^2)                       %MMSE cometido en cada muestra

