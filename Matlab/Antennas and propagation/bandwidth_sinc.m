theta = -pi:0.0001:pi;

D = abs(50*sinc((50*pi.*sin(theta))/50*pi.*sin(theta)).^2);

plot(theta, D);
xlabel('Theta');
ylabel('D(theta)');
xticks(-pi:pi/6:pi);
xticklabels({'-180','-150','-120','-90','-60','-30','0','30','60','90','120','150','180'});
title('Directivity of a sinc function');
grid on;

% Circular diagram
figure;
polar(theta, D);
title('Directivity of a sinc function');
grid on;