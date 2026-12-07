%% Filtrado adaptativo. Filtros MSD y LMS

% En esta práctica se resolverá un problema de señales generadas por modelos autorregresivos
% basados en algoritmos adaptativos tipo MSD estudiados en las clases de teoría. El análisis de
% los resultados de aplicación de este algoritmo permitirá comprender aún mejor sus
% características intrínsecas, que están relacionadas con el método en cómo se estima el
% gradiente del error cuadrático. La facilidad de simulación de procesos utilizando las funciones
% de MATLAB permitirá, además, el análisis de estabilidad y convergencia en función del
% parámetro µ , junto con el análisis gráfico de las diferentes soluciones del problema.
clear all;
close all;
clc;

format short g

% 1. Generar en matlab la señal s[n] con N=1000 muestras, sabiendo que los coeficientes del 
% modelo AR(2) son a_1 = -0.95, a_2 = 0.6 y que v[n] es una señal de ruido blanco con media 0 
% y varianza 0.35

N = 1000;                       % Número de muestras
a1 = -0.95;                      % Coeficiente a1
a2 = 0.6;                       % Coeficiente a2
sigma2 = 0.35;                  % Varianza del ruido

v = randn(1, N)*sqrt(sigma2);   % Ruido blanco
v = v - mean(v);                % Ruido blanco centrado en 0

% Generar la señal s[n] con el modelo AR(2)
s = filter(1, [1, a1, a2], v);

% 2. Generar la señal x[n] sabiendo que r[n]
% es una señal de ruido blanco con varianza 0.75

r = randn(1, N)*sqrt(0.75);     % Ruido blanco r[n]
r = r - mean(r);                % Ruido blanco centrado en 0

% Generar la señal x[n]
x = s + r;

% 3. Considerando un sistema de Wiener con M=2 coeficientes,
% obtener la matriz de autocorrelacion Rx, el vector r_dx y el valor de los pesos W

M=2;                            % Dimension del filtro de Wiener

Rx = xcorr(x, x, 'unbiased');   % Matriz de correlacion R_x
Rx = Rx(N:N+M-1);               % Matriz de correlacion R_x de dimension MxM
Rx = toeplitz(Rx)              % Matriz de correlacion R_x

r_dx = xcorr(s, x, 'unbiased'); % Vector r_dx
r_dx = r_dx(N:N+M-1);           % Vector r_dx de dimension Mx1
r_dx = r_dx'                    % Transpuesta conjugada del vector r_dx

W = inv(Rx)*r_dx                % Vector de pesos W

% Calcular la señal y[n]
y = filter(W, 1, x);

% 4. Calcular el error minimo
epsilon_min = var(s) - r_dx'*W      % Forma teorica

error = y - s;                      % Forma con funciones de matlab
E_min = mean(error.^2) 

%% Analisis de filtrado utilizando los algoritmos MSD y LMS

% En este caso se intentará resolver el problema de cálculo de los pesos “óptimos” de
% este mismo problema pero aplicando las ecuaciones del algoritmo adaptativo basado en el
% modelo de Descenso de Máxima Pendiente (MSD) y el mismo planteamiento con el algoritmo
% LMS (Least-Mean-Square ), tanto para el cálculo de los pesos como para el del error. El guion
% que se muestra a continuación deberá aplicarse para resolver el mismo problema, tanto con el
% modelo visto en clase de algoritmo adaptativo MSD como para el LMS. En ambos casos:

% 1. Establecer unos valores iniciales para el vector de pesos w_k[n]={-4, 3.5}

w_k = [-4; 3.5];                % Vector de pesos iniciales

% 2. Obtener la cota maxima para el valor del factor de convergencia µ de la ecuacion iterativa,
% que asegure la convergencia del algoritmo. Para el calculo de los autovalores
% se empleara la funcion eig(Rx)

mu_max = 2/max(eig(Rx))

% 3. Establecer un valor de µ apropiado para convergencia "suave"

mu = 0.1;                          % Factor de convergencia

% 4. Mediante un bucle for-end, realizar N iteraciones de forma que se puedan alcanzar
% los valores de convergencia para los dos pesos (que deberan ser iguales a W). 
% En cada iteracion se calculara y se almacenara en vectores el valor de los coeficientes w[n]
% y del error cuadratico MMSE[n] a partir de las expresiones conocidas.


for n=1:N
    y_k = Rx*w_k;                                       % Salida del filtro
    w_k = w_k + mu*(r_dx-y_k);                          % Actualizacion de los pesos
    y_msd = filter(w_k, 1, x);                          % Salida del filtro

    e = y_msd - s;
    Error = abs(e.^2);
    MMSE = mean(Error);                                      
    error_msd(n) = var(s) - w_k' * r_dx - r_dx' * w_k + w_k' * Rx * w_k;    
    
    weights(n, 1) = w_k(1);
    weights(n, 2) = w_k(2);
    
    h0(n) = w_k(1,1);
    h1(n) = w_k(2,1);
end


% 5. Representar en una misma pantalla 2 gráficas correspondientes a:
% a) La evolución de los coeficientes w_k[n] en función de n
% b) La evolución del error cuadrático MMSE[n] en función de n

figure;
subplot(2, 1, 1);
plot(h0);
hold on;
plot(h1);
title('Evolucion de los coeficientes w_k[n] en funcion de n');
xlabel('n');
ylabel('w_k[n]');

subplot(2, 1, 2);
plot(error_msd);
title('Evolucion del error cuadratico MMSE[n] en funcion de n');
xlabel('n');
ylabel('$\varepsilon$[n]', 'Interpreter', 'latex');
hold off;

% 6. Representar graficamente en una misma pantalla y con los mismos ejes,
% las ultimas 100 muestras de las señales s[n], x[n], y[n] y epsilon[n]

figure;
subplot(4, 1, 1);
plot(s(N-100:N));
title('Señal s[n] (ultimas 100 muestras)');
xlabel('n');
ylabel('s[n]');
grid on;

subplot(4, 1, 2);
plot(x(N-100:N));
title('Señal x[n] (ultimas 100 muestras)');
xlabel('n');
ylabel('x[n]');
grid on;

subplot(4, 1, 3);
plot(y(N-100:N));
title('Señal y[n] (ultimas 100 muestras)');
xlabel('n');
ylabel('y[n]');
grid on;

subplot(4, 1, 4);
plot(error_msd(N-100:N));
title('Error cuadratico epsilon[n] (ultimas 100 muestras)');
xlabel('n');
ylabel('$\varepsilon$[n]', 'Interpreter', 'latex');
grid on;

figure;

sup_error(Rx, r_dx);
hold on;
plot3(weights(:,1)', weights(:,2)', error_msd, 'r');

figure;

contorno(Rx, r_dx);
hold on;
plot(weights(:,1)', weights(:,2)', 'r');

% 7.Comparar epsilon_min con la media de e[n] y comprobar la desviacion porcentual

epsilon_min = var(s) - r_dx'*W                
epsilon_mean = mean(error_msd)

desviacion = abs(epsilon_min - epsilon_mean)/epsilon_min*100

% 8. Ejecutar de nuevo los pasos anteriores pero con 3 valores diferentes
% del apramtero µ que sean proximos a µ_min, µ_max y (µ_min + µ_max)/2

mu_min = 0.01;                  % Factor de convergencia minimo
mu_med = (mu_min + mu_max)/2;    % Factor de convergencia medio

mu_values = [mu_min, mu_med, mu_max]; % Valores de mu

for i=1:length(mu_values)
    mu = mu_values(i);                          % Factor de convergencia
    w_k = [-4; 3.5];                            % Vector de pesos iniciales

    for n=1:N
        y_k = Rx*w_k;                                       % Salida del filtro
        w_k = w_k + mu*(r_dx-y_k);                          % Actualizacion de los pesos
        h0(n) = w_k(1,1);
        h1(n) = w_k(2,1);

        error_msd(n) = var(s) - w_k' * r_dx - r_dx' * w_k + w_k' * Rx * w_k;    % Error
        E(n+1) = error_msd(n);

        weights(n, 1) = w_k(1);
        weights(n, 2) = w_k(2);
    end

    figure;
    subplot(2, 1, 1);
    plot(h0);
    hold on;
    plot(h1);
    title('Evolucion de los coeficientes w_k[n] en funcion de n con mu = ' + string(mu));
    xlabel('n');
    ylabel('w_k[n]');

    subplot(2, 1, 2);
    plot(E);
    title('Evolucion del error cuadratico MMSE[n] en funcion de n');
    xlabel('n');
    ylabel('$\varepsilon$[n]', 'Interpreter', 'latex');
    hold off;

    figure;
    subplot(4, 1, 1);
    plot(s(N-100:N));
    title('Señal s[n] (ultimas 100 muestras)');
    xlabel('n');
    ylabel('s[n]');
    grid on;

    subplot(4, 1, 2);
    plot(x(N-100:N));
    title('Señal x[n] (ultimas 100 muestras)');
    xlabel('n');
    ylabel('x[n]');
    grid on;

    subplot(4, 1, 3);
    plot(y(N-100:N));
    title('Señal y[n] (ultimas 100 muestras)');
    xlabel('n');
    ylabel('y[n]');
    grid on;

    subplot(4, 1, 4);
    plot(error_msd(N-100:N));
    title('Error cuadratico epsilon[n] (ultimas 100 muestras)');
    xlabel('n');
    ylabel('$\varepsilon$[n]', 'Interpreter', 'latex');
    grid on;

    figure;

    sup_error(Rx, r_dx);
    hold on;
    plot3(weights(:,1)', weights(:,2)', error_msd, 'r');

    figure;

    contorno(Rx, r_dx);
    hold on;
    plot(weights(:,1)', weights(:,2)', 'r');

    epsilon_min = var(s) - r_dx'*W
    epsilon_mean = mean(error_msd)

    desviacion = abs(epsilon_min - epsilon_mean)/epsilon_min*100
end

%% 3. Plantear el mismo problema de filtrado adaptativo utilizando el
%  algoritmo LMS

Wb = [-4; 3.5];
Lambda_max = 3*M*Rx(1,1) %Rx(1,1) = rx(0)
mu_max = 2/Lambda_max;
mu = mu_max/15;
k = 2;

% Inicializar variables
error_lms = zeros(1, N);

for i = M:N
    vector = [x(i:-1:i-M+1)];
    y = (Wb')*vector';

    error_lms(k-1) = v(i) - y;
    ylms(i) = y;
    Wb = Wb + mu*error_lms(k-1)*vector';
    weights1(:, k) = Wb;

    k = k + 1;
end

figure;
subplot(2, 1, 1);
plot(weights1(1, :), 'b');
hold on;
plot(weights1(2, :), 'r');
title('Evolucion de los coeficientes w_k[n] en funcion de n con LMS');
xlabel('n');
ylabel('w_k[n]');
legend('w_0', 'w_1');
hold off;

subplot(2, 1, 2);
plot(error_lms.^2);
title('Error cuadratico LMS');
xlabel('n');
ylabel('$\varepsilon$[n]', 'Interpreter', 'latex');

figure;
subplot(4, 1, 1);
plot(s(N-100:N));
title('Señal s[n] (ultimas 100 muestras)');
xlabel('n');
ylabel('s[n]');
grid on;

subplot(4, 1, 2);
plot(x(N-100:N));
title('Señal x[n] (ultimas 100 muestras)');
xlabel('n');
ylabel('x[n]');
grid on;

subplot(4, 1, 3);
plot(ylms(N-100:N));
title('Señal y[n] (ultimas 100 muestras)');
xlabel('n');
ylabel('y[n]');
grid on;

subplot(4, 1, 4);
plot(error_lms(N-100:N-1));
title('Error cuadratico epsilon[n] (ultimas 100 muestras)');
xlabel('n');
ylabel('$\varepsilon$[n]', 'Interpreter', 'latex');
grid on;

figure;
sup_error(Rx, r_dx);
hold on;
plot3(weights1(1,:), weights1(2,:), error_lms, 'r');

figure;
contorno(Rx, r_dx);
hold on;
plot(weights1(1,:), weights1(2,:), 'r');

% Ejecutar los pasos anteriores con 3 valores de mu distintos
% a mu_min, mu_max y (mu_min + mu_max)/2

mu_min = 0.01;                  % Factor de convergencia minimo
mu_med = (mu_min + mu_max)/2;   % Factor de convergencia medio

mu_values = [mu_min, mu_med, mu_max]; % Valores de mu

error_lms = zeros(1, N);
k = 2;

for j=1:length(mu_values)
    mu = mu_values(j);                          % Factor de convergencia
    Wb = [-4; 3.5];                            % Vector de pesos iniciales
    k = 2;

    for i = M:N
        vector = [x(i:-1:i-M+1)];
        y = (Wb')*vector';

        error_lms(k-1) = v(i) - y;
        ylms(i) = y;
        Wb = Wb + mu*error_lms(k-1)*vector';
        weights2(:, k) = Wb;

        k = k + 1;
    end

    figure;
    subplot(2, 1, 1);
    plot(weights1(1, :), 'b');
    hold on;
    plot(weights1(2, :), 'r');
    title('Evolucion de los coeficientes w_k[n] en funcion de n con LMS y mu = ' + string(mu));
    xlabel('n');
    ylabel('w_k[n]');
    legend('w_0', 'w_1');
    hold off;

    subplot(2, 1, 2);
    plot(error_lms.^2);
    title('Error cuadratico LMS');
    xlabel('n');
    ylabel('$\varepsilon$[n]', 'Interpreter', 'latex');

    figure;
    subplot(4, 1, 1);
    plot(s(N-100:N));
    title('Señal s[n] (ultimas 100 muestras)');
    xlabel('n');
    ylabel('s[n]');
    grid on;

    subplot(4, 1, 2);
    plot(x(N-100:N));
    title('Señal x[n] (ultimas 100 muestras)');
    xlabel('n');
    ylabel('x[n]');
    grid on;

    subplot(4, 1, 3);
    plot(ylms(N-100:N));
    title('Señal y[n] (ultimas 100 muestras)');
    xlabel('n');
    ylabel('y[n]');
    grid on;

    subplot(4, 1, 4);
    plot(error_lms(N-100:N-1));
    title('Error cuadratico epsilon[n] (ultimas 100 muestras)');
    xlabel('n');
    ylabel('$\varepsilon$[n]', 'Interpreter', 'latex');
    grid on;

    figure;
    sup_error(Rx, r_dx);
    hold on;
    plot3(weights2(1,:), weights2(2,:), error_lms, 'r');

    figure;
    contorno(Rx, r_dx);
    hold on;
    plot(weights2(1,:), weights2(2,:), 'r');
end

