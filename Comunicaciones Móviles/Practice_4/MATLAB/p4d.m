
tau=(1e-5)*[1 15 35];
pdb=[-5 -10 -15 ]; 
Ts1=1/1e4;
fd1=10;
Ts2=1/1e5;
fd2=10;

canal_ray=rayleighchan(Ts1,fd1,tau,pdb);
canal_ray2=rayleighchan(Ts2,fd2,tau,pdb);

M=2; % Es el número de niveles de la modulación.
num_bits=500;
tx=randi([0 M-1],num_bits,1); % Genera bits aleatorios.
dpskSig=dpskmod(tx,M); % Modulador

canal_ray.StoreHistory=true;
y_ray=filter(canal_ray,dpskSig);

figure
plot(canal_ray)


tau_m= sum(10.^(pdb/10).*tau)/sum(10.^(pdb/10));

tau_2= sum(10.^(pdb/10).*(tau.^2))/sum(10.^(pdb/10));
sigma1=sqrt(tau_2-tau_m.^2);
bc=1/(5.*sigma1);


canal_ray2.StoreHistory=true;
y_ray=filter(canal_ray2,dpskSig);

figure
plot(canal_ray2)
%%

tau_m2= sum(10.^(pdb/10).*tau)/sum(10.^(pdb/10));

tau_22= sum(10.^(pdb/10).*(tau.^2))/sum(10.^(pdb/10));
sigma2=sqrt(tau_22-tau_m2.^2);
bc2=1/(5.*sigma2);

%%
tau_m= sum(10.^(pdb1/10).*tau1)/sum(10.^(pdb1/10));

tau_2= sum(10.^(pdb1/10).*(tau1.^2))/sum(10.^(pdb1/10));
sigma1=sqrt(tau_2-tau_m.^2);
bc=1/(5.*sigma1);


tau_m2= sum(10.^(pdb2/10).*tau2)/sum(10.^(pdb2/10));

tau_22= sum(10.^(pdb2/10).*(tau2.^2))/sum(10.^(pdb2/10));
sigma2=sqrt(tau_22-tau_m2.^2);
bc2=1/(5.*sigma2);
