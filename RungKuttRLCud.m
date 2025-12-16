function V = RungKuttRLCud(Rud,L,C,Vs) 
a=[0 1;-1/(L*C) -Rud/L]; 
b=[0;1]; 
V=[0;1]; 
t=0; 
dt=0.0000001; 
tf=0.004;
u=Vs/(L*C);
n = floor((tf-t)/dt)+1;
tampil = zeros (n,3); 
vectt = zeros (n,1); 
vectV1 = zeros (n,1); 
vectV2 = zeros (n,1); 
kk = zeros (n,4);
k = 1;

while t<=tf 
    k1=dt*(a*V+b*u); 
    k2=dt*(a*(V+0.5*k1)+b*u); 
    k3=dt*(a*(V+0.5*k2)+b*u); 
    k4=dt*(a*(V+k3)+b*u); 
    tampil (k,:) = [t V(1) V(2)]; 
    vectt (k) = t; 
    vectV1 (k) = V(1); 
    vectV2 (k) = V(2); 
    kk = [k1 k2 k3 k4];
    V=V+(k1+2*k2+2*k3+k4)/6; 
    
    t=t+dt;
    k = k + 1; 
end
disp ([vectt vectV1 vectV2])
figure(); 

plot (vectt,vectV1,'k','LineWidth',1); 
grid on; 
xlabel ('t (s)','FontSize',9); 
ylabel ('Vc (Volt)', ...
    'Fontsize',9);



