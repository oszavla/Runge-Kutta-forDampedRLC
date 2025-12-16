function i = RungeKuttaRLC(R,L,C,Vs)
a=[0 1;-1/(L*C) -R/L];
b=[0;1];
i=[0;1];
t=0;
dt=0.0000001;
tf=0.004;
u=Vs/(L*C);
tampil=[];
vectt=[];
vecti1=[];
vecti2=[];
kk=[];
while t<=tf
    k1=dt*(a*i+b*u);
    k2=dt*(a*(i+0.5*k1)+b*u);
    k3=dt*(a*(i+0.5*k2)+b*u);
    k4=dt*(a*(i+k3)+b*u);
    tampil=[tampil; t i(1) i(2)];
    vectt=[vectt;t];
    vecti1=[vecti1;i(1)];
    vecti2=[vecti2;i(2)];
    kk=[kk; k1 k2 k3 k4];
    i=i+(k1+2*k2+2*k3+k4)/6;
    t=t+dt;
end

figure();
plot (vectt,vecti1,'k','LineWidth',1);
grid on;
xlabel ('Waktu, sekon','FontSize',9);
ylabel ('Nilai Arus Transien, Ampere','Fontsize',9);
