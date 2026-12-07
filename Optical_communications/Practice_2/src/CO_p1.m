% Graph of critical striking angle in terms of the second
% media's refractive index

n1 = 1.5;
% Range of refractive indices for the second medium
n2 = linspace(1, 1.5, 100);
critical_angle = asin(n2 / n1) * (180 / pi);

figure;
plot(n2, critical_angle, 'Linewidth', 2);
xlabel('Refractive index of second medium $n_2$', 'Interpreter', 'latex');
ylabel('Critical angle $\varphi_c$ in degrees', 'Interpreter', 'latex');
title('Critical angle vs. Refractive index of second medium');
grid on;

xlim([1 1.5]);
ylim([0 90]);