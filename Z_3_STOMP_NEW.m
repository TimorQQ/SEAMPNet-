%% STOMP 
clear all;
close all;
clc;

%% STOMP 50psi
clear all;
close all;
clc;
% 原信号50psi
pathname = 'E:\1.个人资料相关文件\20260420-小论文相关\小论文7\20230913-matlab_code(1)\20230913-matlab_code\shock_data\50psi\';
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
M = CRM(4);%观测值个数
N=4096;%信号x的长度
%稀疏矩阵 x本身是稀疏的，定义稀疏矩阵为单位阵x=Psi*theta
Psi = dwtmtx(N,'db10',7); 
%测量矩阵为高斯矩阵
Phi = randn(M,N)/sqrt(N);
%传感矩阵
A = Phi * Psi';
%得到观测向量y
y = Phi * x;
% 恢复重构信号x
tic
theta = CS_StOMP(y,A);
x_r = Psi' * theta;% x=Psi * theta
toc

figure;%画图
    plot(DataMemory4096,'r');%绘出原信号x
    hold on; 
    plot(x_r,'b');%绘出x的恢复信号   
    hold off;  
    legend('50psi Shock wave test signal','STOMP Reconstructed signal')
    title("CR:0.25");
    xlabel('Sampling point(Sa)');	
	ylabel('voltage(V)');
%     legend('50psi冲击波测试信号','STOMP重构信号')
%     title("CR:0.25");
%     xlabel('采样点(Sa)');	
% 	ylabel('电压(V)');
%误差指标      
STOMP_nmse = norm(x_r-x)/norm(x)


%% STOMP 15psi
clear all;
close all;
clc;
% 原信号15psi
pathname = 'E:\1.个人资料相关文件\20260420-小论文相关\小论文7\20230913-matlab_code(1)\20230913-matlab_code\shock_data\15psi\';
filename1 = '20170106_132315(设备2)(通道5).mat';
filename2 = '20190507_142957(设备1)(通道1).mat';
filename= filename2;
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
M = CRM(4);%观测值个数
N=4096;%信号x的长度
%稀疏矩阵 x本身是稀疏的，定义稀疏矩阵为单位阵x=Psi*theta
Psi = dwtmtx(N,'db10',7); 
%测量矩阵为高斯矩阵
Phi = randn(M,N)/sqrt(N);
%传感矩阵
A = Phi * Psi';
%得到观测向量y
y = Phi * x;
% 恢复重构信号x
tic
theta = CS_StOMP(y,A);
x_r = Psi' * theta;% x=Psi * theta
toc

figure;%画图
    plot(DataMemory4096,'r');%绘出原信号x
    hold on; 
    plot(x_r,'b');%绘出x的恢复信号   
    hold off;  
    legend('15psi Shock wave test signal','STOMP Reconstructed signal')
    title("CR:0.25");
    xlabel('Sampling point(Sa)');	
	ylabel('voltage(V)');
%     legend('15psi冲击波测试信号','STOMP重构信号')
%     title("CR:0.25");
%     xlabel('采样点(Sa)');	
% 	ylabel('电压(V)');
%误差指标      
STOMP_nmse = norm(x_r-x)/norm(x)

%% STOMP 5psi
clear all;
close all;
clc;
% 原信号5psi
pathname = 'E:\1.个人资料相关文件\20260420-小论文相关\小论文7\20230913-matlab_code(1)\20230913-matlab_code\shock_data\5psi\';
filename1 = '20170106_132315(设备3)(通道3).mat';
filename2 = '20190507_144931(设备1)(通道7).mat';
filename= filename2;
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
M = CRM(4);%观测值个数
N=4096;%信号x的长度
%稀疏矩阵 x本身是稀疏的，定义稀疏矩阵为单位阵x=Psi*theta
Psi = dwtmtx(N,'db10',7); 
%测量矩阵为高斯矩阵
Phi = randn(M,N)/sqrt(N);
%传感矩阵
A = Phi * Psi';
%得到观测向量y
y = Phi * x;
% 恢复重构信号x
tic
theta = CS_StOMP(y,A);
x_r = Psi' * theta;% x=Psi * theta
toc

figure;%画图
    plot(DataMemory4096,'r');%绘出原信号x
    hold on; 
    plot(x_r,'b');%绘出x的恢复信号   
    hold off;  
     legend('5psi Shock wave test signal','STOMP Reconstructed signal')
    title("CR:0.25");
    xlabel('Sampling point(Sa)');	
	ylabel('voltage(V)');
%     legend('5psi冲击波测试信号','STOMP重构信号')
%     title("CR:0.1");
%     xlabel('采样点(Sa)');	
% 	ylabel('电压(V)');
%误差指标      
STOMP_nmse = norm(x_r-x)/norm(x)