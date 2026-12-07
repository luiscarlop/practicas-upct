clear all;
close all;
Numerator = [-4.14 0 -6.21 0 -2.33 0 0.25];
Denominator = [-4.14 0 -6.21 0 -2.33 0 1];
Den_roots = roots(Denominator);
Num_roots = roots(Numerator);
Rho_s_num = poly([Num_roots(1) Num_roots(2) Num_roots(5)] );
Rho_s_denom = poly([Den_roots(3) Den_roots(4) Den_roots(5)]);
Zin_num = Rho_s_denom + Rho_s_num;
Zin_den = Rho_s_denom - Rho_s_num;
[Quotient,Rest] = deconv(Zin_num,Zin_den(2:4));
Inductance = Quotient;
[Quotient2,Rest2] = deconv(Zin_den(2:4),Rest(3:4));
Capacitance = Quotient2;
[Quotient3,Resto3] = deconv(Rest(3:4),Rest2(3));
Inductance2 = Quotient3(1);
R_load = Quotient3(2);

%%
j = 1i;

% Modulo cuadrado de la transmitancia con 0 =< omega =< 5
npfrec = 200;
w = linspace(0,5,npfrec);
sigma = linspace(0,1,npfrec);

mod_t_jw2 = 0.75./(4.14*w.^6 - 6.2*w.^4 + 2.33*w.^2 + 1);
figure(1);
plot(w,mod_t_jw2);
xlabel('\omega');
ylabel('|T(j\omega)|^2');
title('Modulo al cuadrado de la transmitancia');

[X Y] = meshgrid(sigma, w);
s= X + j*Y;
rho_s = (s.^3 + Rho_s_num(2)*s.^2 + Rho_s_num(3)*s + Rho_s_num(4))./ ...
    (s.^3 + Rho_s_denom(2)*s.^2 + Rho_s_denom(3)*s + Rho_s_denom(4));

mod_rho_s2 = abs(rho_s).^2;
mod_t_s2 = 1 - mod_rho_s2;

figure(2);
surf(X,Y,mod_t_s2);
xlabel('\sigma');
ylabel('\omega');
zlabel('|T(s)|^2');
title('Modulo al cuadrado de la transmitancia');

%% 
% Realiza el cambio de variable s_hat = s.^2 + Omega_0 .^2 / Bs en rho_s y obten de el una grafica de |t(j\omega)|^2 para 50 MHz =< f =< 200 MHz.

Omega0 = 769.53e6;
B = 100e6 * pi;
w = linspace(0.5e8,2e8,200)* 2*pi;
s=j*w;

s_hat = (s.^2 + Omega0.^2)./(B * s);

rho_s_hat = (s_hat.^3 + Rho_s_num(2)*s_hat.^2 + Rho_s_num(3)*s_hat + Rho_s_num(4))./ ...
    (s_hat.^3 + Rho_s_denom(2)*s_hat.^2 + Rho_s_denom(3)*s_hat + Rho_s_denom(4));

mod_rho_s2 = abs(rho_s_hat).^2;
mod_t_s2 = 1 - mod_rho_s2;

figure;
plot(w, mod_t_s2);



