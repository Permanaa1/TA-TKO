clc;
clear;
close all;

%% Plant Sistem Tangki Air
A = 10;

num = [1];
den = [A 0];

plant = tf(num, den);

%% PID Parameter
Kp = 15;
Ki = 0;
Kd = 2;

pid_controller = pid(Kp, Ki, Kd);

%% Closed Loop
system_closed = feedback(pid_controller * plant,1);

%% Grafik
figure;
step(system_closed);
grid on;

title('Respon Sistem Tangki Air PID');

%% Analisis Sistem
info = stepinfo(system_closed)

%% Pole
pole(system_closed)