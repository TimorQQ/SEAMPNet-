%% SAMP
clear all;
close all;
clc;
%% SAMP 50psi
clear all;
close all;
clc;
% 原信号50psi
pathname = 'D:\DDD\20230913-matlab_code\shock_data\50psi\';
filename = '20170106_100507(设备1)(通道4).mat';

load([pathname,filename],'DataMemory');
DataMemory4096 = DataMemory(1:4096,1);

x=DataMemory4096;

%观测值个数 
% 0.5:2048
% 0.4:1639
% 0.3:1229
% 0.25:1024
% 0.1:410
% 0.04:164
% 0.01:41
CRM=[2048,1639,1229,1024,410,164,41];
M = CRM(2);%观测值个数
N=4096;

Psi = dwtmtx(N,'db10',7); 
Phi = randn(M,N)/sqrt(N);%测量矩阵为高斯矩阵  
A = Phi * Psi';%传感矩阵  
y = Phi * x;%得到观测向量y 
K=0.035;
%tic和toc用来记录MATLAB命令执行的时间 
tic %开始计时 
theta = CS_SAMP( y,A,K );  
x_r = Psi'* theta;% x=Psi * theta  
toc %计时结束

figure;  
plot(x_r,'b');%绘出x的恢复信号  
hold on;  
plot(x,'r');%绘出原信号x  
hold off;  
legend('SAMP','Original')  
% fprintf('\n恢复残差：');  
% norm(x_r-x)%恢复残差 
%误差指标   nmse-归一化均方误差    rmse-均方根误差            
SAMP_nmse=norm(x_r-x)/norm(x)