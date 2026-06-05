%%  CCoSaMP 
clear all;
close all;
clc;

%% CoSaMP 50psi

% 原信号50psi
pathname = 'D:\DDD\20230913-matlab_code\shock_data\50psi\';
filename = '20170106_100507(设备1)(通道4).mat';

load([pathname,filename],'DataMemory');
DataMemory4096 = DataMemory(1:4096,1);

x=DataMemory4096;

%-------先验信息-------
%观测值个数 
% 0.5:2048
% 0.4:1639
% 0.3:1229
% 0.25:1024
% 0.1:410
% 0.04:164
% 0.01:41

M = 1024;%观测值个数
N = 4096;%信号x的长度
K = 124;%信号x的稀疏度

%稀疏矩阵 x本身是稀疏的，定义稀疏矩阵为单位阵x=Psi*theta
%  Psi=dwtmtx( N,'sym9',8);
%  Psi=fft(eye(N,N))/sqrt(N);
%  Psi=dwtmtx( N,'sym9',5);
 Psi = dwtmtx(N,'db10',7); 

%测量矩阵为高斯矩阵
Phi = randn(M,N)/sqrt(N);
%传感矩阵 恢复矩阵(测量矩阵*正交反变换矩阵) 
A = Phi * Psi';
%得到观测向量y
y = Phi * x;

% 恢复重构信号x
tic %开始计时 
    hat_y=CCoSaMP(y,A,K,N);
    hat_x=real(Psi'*hat_y.');  
toc %计时结束 
    CCoSaMP_x = hat_x;
figure;  
    plot(x,'r');%绘出原信号x
    hold on; 
    plot(CCoSaMP_x,'b');%绘出x的恢复信号   
    hold off;  
    legend('50psi冲击波测试信号','CCoSaMP重构信号')
    title("CR:0.2");
    xlabel('采样点(Sa)');	
	ylabel('电压(V)');
%误差指标   nmse-归一化均方误差    rmse-均方根误差            
CCoSaMP_nmse=norm(CCoSaMP_x-x)/norm(x)
CCoSaMP_rmse=norm(CCoSaMP_x-x)
