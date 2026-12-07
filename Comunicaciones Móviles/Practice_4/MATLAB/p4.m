
Ts=1/1e3;               % sample period
% Apartado a1: Ts=1/1e4
% Apartado a4: Ts=1/1e3
fd=10;                  % doppler shift
tau=(1e-5)*[1 8 25];    % delays
pdb=[0 -3 -7];          % delays´gain

canal_ray=rayleighchan(Ts,fd,tau,pdb);

M=2; % Es el número de niveles de la modulación.
num_bits=500;
tx=randi([0 M-1],num_bits,1); % Genera bits aleatorios.
dpskSig=dpskmod(tx,M); % Modulador

canal_ray.StoreHistory=true;
y_ray=filter(canal_ray,dpskSig);

plot(canal_ray)
tau_m= sum(10.^(pdb/10).*tau)/sum(10.^(pdb/10));

tau_2= sum(10.^(pdb/10).*(tau.^2))/sum(10.^(pdb/10));
sigma=sqrt(tau_2-tau_m.^2);