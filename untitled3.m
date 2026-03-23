

%% ================== Parameters ==================
m1 = 10;      % kg
m2 = 5;       % kg
b  = 10;      % N.s/m
k1 = 40;      % N/m
k2 = 20;      % N/m

%% ================== State-Space Model ==================
% States: x = [y1; y1_dot; y2; y2_dot]

A = [ 0              1              0              0;
     -(k1+k2)/m1    -b/m1          k2/m1          b/m1;
      0              0              0              1;
      k2/m2          b/m2         -k2/m2         -b/m2 ];

B = [0;
     0;
     0;
     1/m2];

C = eye(4);          % outputs = all states
D = zeros(4,1);

sys = ss(A,B,C,D);

%% ================== Time Vector ==================
t = 0:0.01:10;

%% ================== (a) Constant Force u = 5 N ==================
u_const = 5*ones(size(t));

[y1,t1,x1] = lsim(sys,u_const,t);

figure;
plot(t1,x1(:,1),'b','LineWidth',1.5); hold on;
plot(t1,x1(:,3),'r','LineWidth',1.5);
grid on;
xlabel('Time (s)');
ylabel('Displacement (m)');
legend('y_1','y_2');
title('Response to Constant Force u = 5 N');

%% ================== (b) Impulse Input u = delta(t) ==================
figure;
impulse(sys);
grid on;
title('Impulse Response');

%% ================== Optional: Velocities Plot ==================
figure;
plot(t1,x1(:,2),'b--','LineWidth',1.5); hold on;
plot(t1,x1(:,4),'r--','LineWidth',1.5);
grid on;
xlabel('Time (s)');
ylabel('Velocity (m/s)');
legend('\dot{y}_1','\dot{y}_2');
title('Velocities Response');