%% Señales discretas
% Representación de un impulso unitario
impulso = inline('n == 0');

stem(-20:20, impulso(-20:20), 'o-')
title('Impulso unitario')

%% Representación de un escalón unitario
escalon = inline('n >= 0');

figure
stem(-20:20, escalon(-20:20), 'o-')
title('Escalón unitario')
ylim([-0.5 1.5])

%% Secuencia cosenoidal
A_cos = 3/2;          % Amplitud
n_cos = -20:20;     % Vector de tiempo discreto
x_cos = A_cos*cos(pi*n_cos/13);

figure
stem(n_cos, x_cos, 'filled')
title('Secuencia cosenoidal')
xlabel('n')
ylabel('x[n]')
grid on

%% Secuencia senoidal
A_sen = 3/2;          % Amplitud
n_sen = -20:20;     % Vector de tiempo discreto
x_sen = A_sen*sin(pi*n_sen/11);

figure
stem(n_sen, x_sen, 'filled')
title('Secuencia senoidal')
xlabel('n')
ylabel('x[n]')
grid on

%% Secuencia exponencial decreciente truncada
n_exp = -20:20;                         % Vector de tiempo discreto
x_exp = (0.8).^n_exp .* (n_exp >= 0);   % Truncamiento con escalón unitario

figure
stem(n_exp, x_exp, 'filled')
title('Secuencia exponencial decreciente truncada')
xlabel('n')
ylabel('x[n]')
grid on

%% Secuencia bidimensional cosenoidal
A_2D_cos = 5/2;                % Amplitud
[n1, n2] = meshgrid(0:99, 0:79);
x_2D_cos = A_2D_cos*cos((pi*n1/10) + (pi*n2/20));

figure
surf(n1, n2, x_2D_cos)
colormap('gray')
title('Secuencia bidimensional cosenoidal')
xlabel('n1')
ylabel('n2')
zlabel('x[n1,n2]')
grid on

%% SISTEMAS FIR
% Sistema diferenciador
n_diff = -20:20;                          % eje temporal elegido para h[n]
h_diff = (n_diff == 0) - (n_diff == 1); % h[n] = delta[n] - delta[n-1]

y_diff = filter([1 -1], 1, x_cos);    % respuesta usando filter
y_diff_conv = conv(x_cos, h_diff);    % respuesta usando conv
n_y_diff = (n_cos(1)+n_diff(1)) : (n_cos(end)+n_diff(end)); % eje temporal de y[n]

figure
stem(n_diff, h_diff, 'filled'); grid on;
title('Respuesta al impulso del sistema diferenciador h[n]')
xlabel('n')
ylabel('h[n]')

figure
subplot(3,1,1)
stem(n_cos, x_cos, 'filled')
title('Señal de entrada (secuencia cosenoidal)')
xlabel('n')
ylabel('x[n]')
grid on


subplot(3,1,2)
stem(n_cos, y_diff, 'filled')
title('Secuencia de salida del sistema diferenciador mediante filter')
xlabel('n')
ylabel('y[n]')
grid on

subplot(3,1,3)
stem(n_y_diff, y_diff_conv, 'filled')
title('Secuencia de salida del sistema diferenciador mediante conv')
xlabel('n')
ylabel('y[n]')
xlim([-20 20])
grid on

%% Sistema promedio deslizante
a1 = [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1]; % coeficientes del sistema
M1 = 0; M2 = 9;                            % longitudes de la ventana
n_avg = -M1:M2;                            % eje temporal elegido para h[n]
h_avg = ones(1, M1 + M2 + 1) / (M1 + M2 + 1); % h[n] = (1/(M1+M2+1)) * sum(delta[n-i]), i=0..M2

figure
stem(n_avg, h_avg, 'filled'); grid on;
title('Respuesta al impulso del sistema promedio deslizante h[n]')
xlabel('n')
ylabel('h[n]')
ylim([-0.1 0.2]); xlim([-10 10]);

y_avg = filter(a1, 1, x_cos);            % respuesta usando filter
y_avg_conv = conv(x_cos, h_avg);
n_y_avg = (n_cos(1)+n_avg(1)) : (n_cos(end)+n_avg(end)); % eje temporal de y[n]

figure
subplot(3,1,1)
stem(n_cos, x_cos, 'filled')
title('Señal de entrada (secuencia cosenoidal)')
xlabel('n')
ylabel('x[n]')
grid on

subplot(3,1,2)
stem(n_cos, y_avg, 'filled')
title('Secuencia de salida del sistema promedio deslizante mediante filter')
xlabel('n')
ylabel('y[n]')
grid on

subplot(3,1,3)
stem(n_y_avg, y_avg_conv, 'filled')
title('Secuencia de salida del sistema promedio deslizante mediante conv')
xlabel('n')
ylabel('y[n]')
grid on

%% SISTEMAS IIR
% Sistema de polo unico
a = [1 -0.8]; b = 1;                         % coeficiente del sistema
n_pole = -20:20;                             % eje temporal elegido para y[n]
h_pole = 0.8.^(n_pole) .* (n_pole >= 0);   % h[n] = (0.8)^n * u[n]
y_pole = filter(b, a, x_cos);                % respuesta usando filter

figure
stem(n_pole, h_pole, 'filled'); grid on;
title('Respuesta al impulso del sistema de polo único h[n]')
xlabel('n')
ylabel('h[n]')
ylim([-0.1 1]); xlim([-10 20]);

figure
subplot(2,1,1)
stem(n_cos, x_cos, 'filled')
title('Señal de entrada (secuencia cosenoidal)')
xlabel('n')
ylabel('x[n]')
grid on 

subplot(2,1,2)
stem(n_pole, y_pole, 'filled')
title('Secuencia de salida del sistema de polo único mediante')
xlabel('n')
ylabel('y[n]')
grid on

%% Sistema promedio deslizante 2D
M1_2D = 3; M2_2D = 3; M3_2D = 3; M4_2D = 3;                % longitudes de la ventana
n1_2D = -M1_2D:M2_2D; n2_2D = -M3_2D:M4_2D;               % eje temporal elegido para h[n1,n2]
h_avg_2D = ones(M1_2D + M2_2D + 1, M3_2D + M4_2D + 1) / ((M1_2D + M2_2D + 1) * (M3_2D + M4_2D + 1)); % h[n1,n2]

figure
stem3(n1_2D, n2_2D, h_avg_2D, 'filled')
title('Respuesta al impulso del sistema promedio deslizante 2D h[n1,n2]')
xlabel('n1')
ylabel('n2')
zlabel('h[n1,n2]')
grid on

y_avg_2D = conv2(x_2D_cos, h_avg_2D);                        % respuesta usando conv2
[n1_y_2D, n2_y_2D] = meshgrid((n1(1)+n1_2D(1)):(n1(end)+n1_2D(end)), (n2(1)+n2_2D(1)):(n2(end)+n2_2D(end))); % eje temporal de y[n1,n2] 

figure
surf(n1_y_2D, n2_y_2D, y_avg_2D)
title('Señal de salida del sistema promedio deslizante 2D mediante conv2')
colormap('gray')
xlabel('n1')
ylabel('n2')
zlabel('y[n1,n2]')
grid on