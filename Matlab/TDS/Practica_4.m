%% APARTADO 1
% === Sección de Caracterización de Sistemas LTI ===

% Definir los coeficientes del numerador B (ceros) y denominador A (polos)
% Ejemplo para un sistema H(z) = B(z)/A(z)
% H(z) = (b0 + b1*z^-1 + ...)/(a0 + a1*z^-1 + ...)
% Los coeficientes deben ser listados en orden de potencia creciente de z^-1.
% Sustituir B y A con los coeficientes de cada sistema (H1, H2, H3, H4)

B = [1];
A = [1, -0.85*sqrt(2), 0.7225]; % <-- Ejemplo para el Sistema 1

% Parámetros para la respuesta en frecuencia
N_puntos = 1000; % Número de puntos para calcular la respuesta en frecuencia
[H, w] = freqz(B, A, N_puntos, 'whole'); % Respuesta en frecuencia H(ejw) en [0, 2*pi]

% Parámetros para la respuesta al impulso
N_muestras = 50; % Número de muestras a calcular
[h, n] = impz(B, A, N_muestras); % Respuesta al impulso

% ------------------------------------------------------------------
% --- Representación Gráfica ---
% ------------------------------------------------------------------

% 1. Diagrama de ceros y polos
figure;
zplane(B, A);
title('Diagrama de Ceros y Polos de H(z)');
% 
% 2. Módulo de la Respuesta en Frecuencia |H(ejw)|
figure;
plot(w, abs(H));
title('|H(e^{j\omega})| - Módulo de la Respuesta en Frecuencia');
xlabel('\omega (rad)'); % Etiqueta del eje de frecuencias
ylabel('|H|');

% 3. Respuesta al Impulso h[n]
figure;
stem(n, h);
title('h[n] - Respuesta al Impulso');
xlabel('n (muestras)'); % Etiqueta del eje temporal
ylabel('h[n]');

% Ajustar el espaciado entre subplots
% sgtitle('Caracterización del Sistema LTI'); % Título general

%% APARTADO 2

B = [1, -0.85*sqrt(2), 0.7225];
A = [1]; % <-- Ejemplo para el Sistema 2

% Parámetros para la respuesta en frecuencia
N_puntos = 1000; % Número de puntos para calcular la respuesta en frecuencia
[H, w] = freqz(B, A, N_puntos, 'whole'); % Respuesta en frecuencia H(ejw) en [0, 2*pi]

% Parámetros para la respuesta al impulso
N_muestras = 50; % Número de muestras a calcular
[h, n] = impz(B, A, N_muestras); % Respuesta al impulso

% ------------------------------------------------------------------
% --- Representación Gráfica ---
% ------------------------------------------------------------------

% 1. Diagrama de ceros y polos
figure;
zplane(B, A);
title('Diagrama de Ceros y Polos de H(z)');
% 
% 2. Módulo de la Respuesta en Frecuencia |H(ejw)|
figure;
plot(w, abs(H));
title('|H(e^{j\omega})| - Módulo de la Respuesta en Frecuencia');
xlabel('\omega (rad)'); % Etiqueta del eje de frecuencias
ylabel('|H|');

% 3. Respuesta al Impulso h[n]
figure;
stem(n, h);
title('h[n] - Respuesta al Impulso');
xlabel('n (muestras)'); % Etiqueta del eje temporal
ylabel('h[n]');

%% APARTADO 

B = [1];
A = [1, -0.95*sqrt(2), 0.9025]; % <-- Ejemplo para el Sistema 3

% Parámetros para la respuesta en frecuencia
N_puntos = 1000; % Número de puntos para calcular la respuesta en frecuencia
[H, w] = freqz(B, A, N_puntos, 'whole'); % Respuesta en frecuencia H(ejw) en [0, 2*pi]

% Parámetros para la respuesta al impulso
N_muestras = 50; % Número de muestras a calcular
[h, n] = impz(B, A, N_muestras); % Respuesta al impulso

% ------------------------------------------------------------------
% --- Representación Gráfica ---
% ------------------------------------------------------------------

% 1. Diagrama de ceros y polos
figure;
zplane(B, A);
title('Diagrama de Ceros y Polos de H(z)');
% 
% 2. Módulo de la Respuesta en Frecuencia |H(ejw)|
figure;
plot(w, abs(H));
title('|H(e^{j\omega})| - Módulo de la Respuesta en Frecuencia');
xlabel('\omega (rad)'); % Etiqueta del eje de frecuencias
ylabel('|H|');

% 3. Respuesta al Impulso h[n]
figure;
stem(n, h);
title('h[n] - Respuesta al Impulso');
xlabel('n (muestras)'); % Etiqueta del eje temporal
ylabel('h[n]');

%% APARTADO 4

B = [1, -0.95*sqrt(2), 0.9025];
A = [1]; % <-- Ejemplo para el Sistema 4

% Parámetros para la respuesta en frecuencia
N_puntos = 1000; % Número de puntos para calcular la respuesta en frecuencia
[H, w] = freqz(B, A, N_puntos, 'whole'); % Respuesta en frecuencia H(ejw) en [0, 2*pi]

% Parámetros para la respuesta al impulso
N_muestras = 50; % Número de muestras a calcular
[h, n] = impz(B, A, N_muestras); % Respuesta al impulso

% ------------------------------------------------------------------
% --- Representación Gráfica ---
% ------------------------------------------------------------------

% 1. Diagrama de ceros y polos
figure;
zplane(B, A);
title('Diagrama de Ceros y Polos de H(z)');
% 
% 2. Módulo de la Respuesta en Frecuencia |H(ejw)|
figure;
plot(w, abs(H));
title('|H(e^{j\omega})| - Módulo de la Respuesta en Frecuencia');
xlabel('\omega (rad)'); % Etiqueta del eje de frecuencias
ylabel('|H|');

% 3. Respuesta al Impulso h[n]
figure;
stem(n, h);
title('h[n] - Respuesta al Impulso');
xlabel('n (muestras)'); % Etiqueta del eje temporal
ylabel('h[n]');

%% APARTADO 5
% === Sección de Fase Lineal ===

% Definir los coeficientes del numerador B (ceros) y denominador A (polos)
% Sustituir B y A con los coeficientes de cada sistema (H5, H6, H7, H8)

 B = [-1, 2, 3, 6, 3, 2, -1]; % <-- Ejemplo para el Sistema 5
 A = [1];

% Parámetros de frecuencia
N_puntos = 1000;
w = (0:N_puntos-1)' * 2*pi/N_puntos; % Vector de frecuencias de 0 a 2*pi

% Respuesta en frecuencia
[H, w] = freqz(B, A, N_puntos, 'whole');

% Retardo de Grupo
[Gd, w_gd] = grpdelay(B, A, N_puntos, 'whole'); % Calcular el retardo de grupo

% ------------------------------------------------------------------
% --- Representación Gráfica ---
% ------------------------------------------------------------------

% 1. Diagrama de ceros y polos
figure;
zplane(B, A);
title('Diagrama de Ceros y Polos de H(z)');

% 2. Módulo y Fase de la Respuesta en Frecuencia
figure;
yyaxis left; % Eje Y izquierdo para el módulo
plot(w, abs(H));
ylabel('|H| - Módulo');
title('Respuesta en Frecuencia: Módulo y Fase');

yyaxis right; % Eje Y derecho para la fase
fase_rad = angle(H); % Fase en radianes
fase_unwrapped = unwrap(fase_rad); % Desenrollar la fase
plot(w, fase_unwrapped);
ylabel('\phi(e^{j\omega}) (rad) - Fase Desenrollada');
xlabel('\omega (rad)');

% 3. Respuesta al Impulso h[n]
figure;
N_muestras = length(B); % Para FIR, el número de muestras es length(B)
[h, n] = impz(B, A, N_muestras);
stem(n, h);
title('h[n] - Respuesta al Impulso');
xlabel('n (muestras)');
ylabel('h[n]');

% 4. Retardo de Grupo
figure;
plot(w_gd, Gd);
title('\tau_g(\omega) - Retardo de Grupo');
xlabel('\omega (rad)');
ylabel('\tau_g(\omega) (muestras)');

%% APARTADO 6

 B = [-1, 2, 3, 3, 2, -1]; % <-- Ejemplo para el Sistema 6
 A = [1];

% Parámetros de frecuencia
N_puntos = 1000;
w = (0:N_puntos-1)' * 2*pi/N_puntos; % Vector de frecuencias de 0 a 2*pi

% Respuesta en frecuencia
[H, w] = freqz(B, A, N_puntos, 'whole');

% Retardo de Grupo
[Gd, w_gd] = grpdelay(B, A, N_puntos, 'whole'); % Calcular el retardo de grupo

% ------------------------------------------------------------------
% --- Representación Gráfica ---
% ------------------------------------------------------------------

% 1. Diagrama de ceros y polos
figure;
zplane(B, A);
title('Diagrama de Ceros y Polos de H(z)');

% 2. Módulo y Fase de la Respuesta en Frecuencia
figure;
yyaxis left; % Eje Y izquierdo para el módulo
plot(w, abs(H));
ylabel('|H| - Módulo');
title('Respuesta en Frecuencia: Módulo y Fase');

yyaxis right; % Eje Y derecho para la fase
fase_rad = angle(H); % Fase en radianes
fase_unwrapped = unwrap(fase_rad); % Desenrollar la fase
plot(w, fase_unwrapped);
ylabel('\phi(e^{j\omega}) (rad) - Fase Desenrollada');
xlabel('\omega (rad)');

% 3. Respuesta al Impulso h[n]
figure;
N_muestras = length(B); % Para FIR, el número de muestras es length(B)
[h, n] = impz(B, A, N_muestras);
stem(n, h);
title('h[n] - Respuesta al Impulso');
xlabel('n (muestras)');
ylabel('h[n]');

% 4. Retardo de Grupo
figure;
plot(w_gd, Gd);
title('\tau_g(\omega) - Retardo de Grupo');
xlabel('\omega (rad)');
ylabel('\tau_g(\omega) (muestras)');

%% APARTADO 7

B = [-1, 2, 3, 0, -3, -2, 1]; % <-- Ejemplo para el Sistema 7
 A = [1];

% Parámetros de frecuencia
N_puntos = 1000;
w = (0:N_puntos-1)' * 2*pi/N_puntos; % Vector de frecuencias de 0 a 2*pi

% Respuesta en frecuencia
[H, w] = freqz(B, A, N_puntos, 'whole');

% Retardo de Grupo
[Gd, w_gd] = grpdelay(B, A, N_puntos, 'whole'); % Calcular el retardo de grupo

% ------------------------------------------------------------------
% --- Representación Gráfica ---
% ------------------------------------------------------------------

% 1. Diagrama de ceros y polos
figure;
zplane(B, A);
title('Diagrama de Ceros y Polos de H(z)');

% 2. Módulo y Fase de la Respuesta en Frecuencia
figure;
yyaxis left; % Eje Y izquierdo para el módulo
plot(w, abs(H));
ylabel('|H| - Módulo');
title('Respuesta en Frecuencia: Módulo y Fase');

yyaxis right; % Eje Y derecho para la fase
fase_rad = angle(H); % Fase en radianes
fase_unwrapped = unwrap(fase_rad); % Desenrollar la fase
plot(w, fase_unwrapped);
ylabel('\phi(e^{j\omega}) (rad) - Fase Desenrollada');
xlabel('\omega (rad)');

% 3. Respuesta al Impulso h[n]
figure;
N_muestras = length(B); % Para FIR, el número de muestras es length(B)
[h, n] = impz(B, A, N_muestras);
stem(n, h);
title('h[n] - Respuesta al Impulso');
xlabel('n (muestras)');
ylabel('h[n]');

% 4. Retardo de Grupo
figure;
plot(w_gd, Gd);
title('\tau_g(\omega) - Retardo de Grupo');
xlabel('\omega (rad)');
ylabel('\tau_g(\omega) (muestras)');


%% APARTADO 8

B = [-1, 2, 3, -3, -2, 1]; % <-- Ejemplo para el Sistema 8
 A = [1];

% Parámetros de frecuencia
N_puntos = 1000;
w = (0:N_puntos-1)' * 2*pi/N_puntos; % Vector de frecuencias de 0 a 2*pi

% Respuesta en frecuencia
[H, w] = freqz(B, A, N_puntos, 'whole');

% Retardo de Grupo
[Gd, w_gd] = grpdelay(B, A, N_puntos, 'whole'); % Calcular el retardo de grupo

% ------------------------------------------------------------------
% --- Representación Gráfica ---
% ------------------------------------------------------------------

% 1. Diagrama de ceros y polos
figure;
zplane(B, A);
title('Diagrama de Ceros y Polos de H(z)');

% 2. Módulo y Fase de la Respuesta en Frecuencia
figure;
yyaxis left; % Eje Y izquierdo para el módulo
plot(w, abs(H));
ylabel('|H| - Módulo');
title('Respuesta en Frecuencia: Módulo y Fase');

yyaxis right; % Eje Y derecho para la fase
fase_rad = angle(H); % Fase en radianes
fase_unwrapped = unwrap(fase_rad); % Desenrollar la fase
plot(w, fase_unwrapped);
ylabel('\phi(e^{j\omega}) (rad) - Fase Desenrollada');
xlabel('\omega (rad)');

% 3. Respuesta al Impulso h[n]
figure;
N_muestras = length(B); % Para FIR, el número de muestras es length(B)
[h, n] = impz(B, A, N_muestras);
stem(n, h);
title('h[n] - Respuesta al Impulso');
xlabel('n (muestras)');
ylabel('h[n]');

% 4. Retardo de Grupo
figure;
plot(w_gd, Gd);
title('\tau_g(\omega) - Retardo de Grupo');
xlabel('\omega (rad)');
ylabel('\tau_g(\omega) (muestras)');

%% Apartado 9
% === Sección de Estabilidad  ===

% Sustituir B y A para el Sistema 9 y 10

% Parámetros para la respuesta al impulso
N_muestras = 50; % Número de muestras a calcular

% ------------------------------------------------------------------
% --- Representación Gráfica (Sistema 9) ---
% ------------------------------------------------------------------
B9 = [1];
A9 = [1, -0.85*sqrt(2), 0.7225]; % Coeficientes del Sistema 9 (idéntico al H1)

figure;
zplane(B9, A9);
title('H9(z): Diagrama de Ceros y Polos');

figure;
[h9, n9] = impz(B9, A9, N_muestras);
stem(n9, h9);
title('H9(z): Respuesta al Impulso');
xlabel('n (muestras)');

%% APARTADO 10

B10 = [1];
A10 = [1, -1.5625, 1.5625]; % Coeficientes del Sistema 10

figure;
zplane(B10, A10);
title('H10(z): Diagrama de Ceros y Polos');

figure;
[h10, n10] = impz(B10, A10, N_muestras);
stem(n10, h10);
title('H10(z): Respuesta al Impulso');
xlabel('n (muestras)');


%% SISTEMAS PASO TODO

B11 = [1, -0.85^(-1)*sqrt(2), 0.7225^(-1)];
A11 = [1, -0.85*sqrt(2), 0.7225];  % Coeficientes de A(z)

% Parámetros de frecuencia y tiempo
N_puntos = 1000;
w = (0:N_puntos-1)' * 2*pi/N_puntos;

% Respuesta en frecuencia y Retardo de Grupo
[H, w] = freqz(B11, A11, N_puntos, 'whole');
[Gd, w_gd] = grpdelay(B11, A11, N_puntos, 'whole');

% Respuesta al impulso
N_muestras = 20;
[h, n] = impz(B11, A11, N_muestras);

% ------------------------------------------------------------------
% --- Representación Gráfica ---
% ------------------------------------------------------------------
% 1. Diagrama de ceros y polos
figure;
zplane(B11, A11);
title('H11(z): Diagrama de Ceros y Polos (Sistema Paso-Todo)');

% 2. Módulo y Fase
figure;
yyaxis left;
plot(w, abs(H));
ylabel('|H| - Módulo');
title('Respuesta en Frecuencia');

yyaxis right;
fase_unwrapped = unwrap(angle(H));
plot(w, fase_unwrapped);
ylabel('\phi(e^{j\omega}) (rad) - Fase');
xlabel('\omega (rad)');

% 3. Retardo de Grupo
figure;
plot(w_gd, Gd);
title('\tau_g(\omega) - Retardo de Grupo');
xlabel('\omega (rad)');
ylabel('\tau_g(\omega) (muestras)');

% 4. Respuesta al Impulso
figure;
stem(n, h);
title('h[n] - Respuesta al Impulso');
xlabel('n (muestras)');
ylabel('h[n]');

%% Sistemas de Fase Mínima

% Sistema 12: Fase Mínima
B12 = [0.4211, 0.5895, 0.1895, -0.1053, -0.0947]; % Numerador
A12 = [1]; % Denominador (FIR)

% Sistema 13: Fase No Mínima
B13 = [-0.1895, -0.0211, 0.4947, 0.5053, 0.2105]; % Numerador
A13 = [1];

% Parámetros de frecuencia
N_puntos = 1000;
w = (0:N_puntos-1)' * 2*pi/N_puntos;

% ------------------------------------------------------------------
% --- Representación Gráfica (Sistema 12) ---
% ------------------------------------------------------------------
% H12: Ceros y Polos
figure;
zplane(B12, A12);
title('H12(z): Ceros y Polos');

% H12: Módulo y Fase
figure;
[H12, w12] = freqz(B12, A12, N_puntos, 'whole');
yyaxis left; plot(w12, abs(H12)); ylabel('|H12|');
yyaxis right; plot(w12, unwrap(angle(H12))); ylabel('\phi_{12} (rad)');
xlabel('\omega (rad)'); title('H12: Respuesta en Frecuencia');

% ------------------------------------------------------------------
% --- Representación Gráfica (Sistema 13) ---
% ------------------------------------------------------------------

% H13: Ceros y Polos
figure;
zplane(B13, A13);
title('H13(z): Ceros y Polos');

% H13: Módulo y Fase
figure;
[H13, w13] = freqz(B13, A13, N_puntos, 'whole');
yyaxis left; plot(w13, abs(H13)); ylabel('|H13|');
yyaxis right; plot(w13, unwrap(angle(H13))); ylabel('\phi_{13} (rad)');
xlabel('\omega (rad)'); title('H13: Respuesta en Frecuencia');

% Retardo de Grupo
figure;
[Gd12, wgd12] = grpdelay(B12, A12, N_puntos, 'whole');
[Gd13, wgd13] = grpdelay(B13, A13, N_puntos, 'whole');
plot(wgd12, Gd12, 'b')
title('Retardo de Grupo: H12');
xlabel('\omega (rad)');
ylabel('\tau_g(\omega) (muestras)');


figure;
plot(wgd13, Gd13, 'r');
title('Retardo de Grupo: H13');
xlabel('\omega (rad)');
ylabel('\tau_g(\omega) (muestras)');
