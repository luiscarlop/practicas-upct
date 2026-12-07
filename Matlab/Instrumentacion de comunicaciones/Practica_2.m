%Genera la secuencia x[n]=(1/2)^n*u[n] y seleccionar los valores adecuados  de los
%argumentos de la funcion czt() para realizar las siguientes operaciones:

% Representar graficamente la Ganancia (en dB) de X(z), haciendo uso de las funciones abs() y phase() y de las expresiones
% Representar graficamente a TF de la señal discreta x[n] utilizando la funcion fft() con el mismo numero de puntos que la TZ
% Repetir los apartados anteriores para valores de otras ROC.

n = 0:0.1:100;
x1 = (1/2).^n;
M = 1000;
W = exp(-1i*2*pi/M);
R = 0.7;
X1 = czt(x1,M,W,R);

% Calcular la funcion X(z) para una ROC valida
figure;

subplot(2,1,1);
plot(20*log10(abs(X1)));
title('Ganancia de X(z)');

subplot(2,1,2);
plot(angle(X1));
title('Fase de X(z)');

%% Representar graficamente la TF de la señal discreta x[n]
w = linspace(0,2*pi);
X1 = fft(x1,M);
figure;
plot(abs(X1));
title('TF de la señal discreta x[n]');
xlabel('Frecuencia');
ylabel('Amplitud');


%% Realizar las mismas operaciones que antes para las siguientes secuencias
% x[n]=u[n]
x2 = heaviside(n);
R = 1;
X2 = czt(x2,M,W,R);

% Calcular la funcion X(z) para una ROC valida
figure;

subplot(2,1,1);
plot(20*log10(abs(X2)));
title('Ganancia de X(z)');
xlabel('Frecuencia');
ylabel('Amplitud');

subplot(2,1,2);
plot(angle(X2));
title('Fase de X(z)');
xlabel('Frecuencia');
ylabel('Fase');

%% Representar graficamente la TF de la señal discreta x[n]
X2 = fft(x2,M);

figure;
plot(abs(X2));
title('TF de la señal discreta x[n]');  
xlabel('Frecuencia');
ylabel('Amplitud');

%% x[n]=(1/2)^n*(u[n]-u[n-3])
x3 = (1/2).^n.*(heaviside(n)-heaviside(n-3));
R = 0.7;
X3 = czt(x3,M,W,R);

% Calcular la funcion X(z) para una ROC valida
figure;

subplot(2,1,1);
plot(20*log10(abs(X3)));
title('Ganancia de X(z)');
xlabel('Frecuencia');
ylabel('Amplitud');

subplot(2,1,2);
plot(angle(X3));
title('Fase de X(z)');
xlabel('Frecuencia');
ylabel('Fase');

%% Representar graficamente la TF de la señal discreta x[n]
X3 = fft(x3,M);

figure;
plot(abs(X3));
title('TF de la señal discreta x[n]');
xlabel('Frecuencia');
ylabel('Amplitud');

%% Parte 2 de la practica
% Definicion de funciones H(z) y diagramas de polos y ceros
% H(z) = (1-0.5z^-1)/(1+2z^-1)

Ts = -1;
H1 = zpk([0.5], [-2], 1, Ts);
figure;
pzmap(H1);
set(findall(gca, 'Type', 'line'), 'LineWidth', 2);
title('Diagrama de polos y ceros de H(z)');
xlabel('Real');
ylabel('Imaginario');

% H(z) = (1-2*exp(-j*pi/4)*z^-1)*(1-2*exp(-j*pi/4)*z^-1)

H1 = zpk([2*exp(-1i*pi/4)], [2*exp(-1i*pi/4)], 1, Ts);

%% Coso raro
Ts = -1;
H1 = zpk([1i*(sqrt(2)/2), -1i*(sqrt(2)/2)], [0.25 + 1i*(sqrt(0.95)/2), 0.25 - 1i*(sqrt(0.95)/2)], 1, Ts);
figure;
pzmap(H1);
set(findall(gca, 'Type', 'line'), 'LineWidth', 2);
title('Diagrama de polos y ceros de H(z)');
xlabel('Real');
ylabel('Imaginario');

