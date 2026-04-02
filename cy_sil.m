
ts=0;
dt=0.01
D=0.01
L=D*1.4;
win=0.61%rad per second
A1=3.14*D*D;%area
V1=A1*L*0.01
P1=10^5;#atm pre
T1=300;%atm temp
r=L/2;
mu=0.7;
gemma=1.3;
theta=0;
theta_dot=0;
while(ts<10)
if(theta< 3.14/2)
P2=P1;
V2=r*cos(theta)*A1+V1;
T2=V2*T1/V1;
V3=V1;
P3=P2*((V2/V3)^gemma);
T3=((P3*V3)/(P2*V2))*T2
V4=V3;
af=0.000001;
dH=(44*(10^6))*af;
T4=T3+(dH/(54.3*8+41.3*9+32.7*47));
P4=P3*(T4/T3);
F4=P4*A1;
alpha=acos((r*cos(theta))/L);
T=F4/(cos(alpha)+mu*sin(alpha));
dm=alpha+theta;
if (dm>(3.14/2))
  Fw=T*cos(dm-(3.14/2));
else
  Fw=T*cos((3.14/2)-dm);
endif
I=10;
theta_dot_dot=(Fw*r)/I;
endif
theta_dot+=theta_dot_dot*dt;
theta+=theta_dot*dt+0.5*theta_dot_dot*dt*dt;
plot(ts,theta_dot);
hold on;
ts+=dt;
theta_dot_dot=0;
endwhile
