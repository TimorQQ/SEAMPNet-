%% STOMP 
clear all;
close all;
clc;

%% STOMP 50psi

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
M = CRM(4);%观测值个数
N=4096;%信号x的长度
K=124;%信号x的稀疏度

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
% 绘图
% figure;
% plot(x_r,'k.-');%绘出x的恢复信号
% hold on;
% plot(x,'r');%绘出原信号x
% hold off;
% legend('STOMP','Original')
% title("50psi");

plot(DataMemory4096,'r');%绘出原信号x
    hold on; 
    plot(x_r,'b');%绘出x的恢复信号   
    hold off;  
    legend('50psi冲击波测试信号','STOMP重构信号')
    title("CR:0.1");
    xlabel('采样点(Sa)');	
	ylabel('电压(V)');

%误差指标   nmse-归一化均方误差    rmse-均方根误差            
STOMP_nmse = norm(x_r-x)/norm(x)
% STOMP_rmse = norm(x_r-x)

%% STOMP 15psi
clear all;
close all;
clc;
% 原信号15psi
pathname = 'D:\DDD\20230913-matlab_code\shock_data\15psi\';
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
M = CRM(1);%观测值个数
% M=1024;%观测值个数
N=4096;%信号x的长度
K=145;%信号x的稀疏度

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
% 绘图
figure;
plot(DataMemory4096,'r');%绘出原信号x
    hold on; 
    plot(x_r,'b');%绘出x的恢复信号   
    hold off;  
    legend('15psi冲击波测试信号','STOMP重构信号')
    title("CR:0.5");
    xlabel('采样点(Sa)');	
	ylabel('电压(V)');


% plot(x_r,'k.-');%绘出x的恢复信号
% hold on;
% plot(x,'r');%绘出原信号x
% hold off;
% legend('STOMP','Original')
% title("15psi");
%误差指标   nmse-归一化均方误差    rmse-均方根误差            
STOMP_nmse = norm(x_r-x)/norm(x)
% STOMP_rmse = norm(x_r-x)

%% STOMP 5psi

% 原信号5psi
pathname = 'D:\DDD\20230913-matlab_code\shock_data\5psi\';
filename1 = '20170106_132315(设备3)(通道3).mat';
filename2 = '20190507_144931(设备1)(通道7).mat';

filename= filename2

load([pathname,filename],'DataMemory');
DataMemory4096 = DataMemory(1:4096,1);

x=DataMemory4096;
M=1024;%观测值个数  采样率
N=4096;%信号x的长度
K=145;%信号x的稀疏度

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
% 绘图
figure;
% plot(x_r,'k.-');%绘出x的恢复信号
% hold on;
% plot(x,'r');%绘出原信号x
% hold off;
% legend('STOMP','Original')
% title("5psi");

plot(DataMemory4096,'r');%绘出原信号x
    hold on; 
    plot(x_r,'b');%绘出x的恢复信号   
    hold off;  
    legend('5psi冲击波测试信号','STOMP重构信号')
    title("CR:0.25");
    xlabel('采样点(Sa)');	
	ylabel('电压(V)');

%误差指标   nmse-归一化均方误差    rmse-均方根误差            
STOMP_nmse = norm(x_r-x)/norm(x)
STOMP_rmse = norm(x_r-x)