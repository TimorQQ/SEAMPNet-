%% OMP 
clear all;
close all;
clc;

%% OMP 50psi
clear all;
close all;
clc;
% 原信号50psi
pathname = 'D:\DDD\20230913-matlab_code\shock_data\50psi\';
filename = '20170106_100507(设备1)(通道4).mat';

load([pathname,filename],'DataMemory');
DataMemory4096 = DataMemory(1:4096,1);

x=DataMemory4096;
%----先验条件-----------------------
%-------先验信息-------
%观测值个数 
% 0.5:2048
% 0.4:1639
% 0.3:1229
% 0.25:1024
% 0.1:410
% 0.04:164
% 0.01:41
CRM=[2048,1639,1229,1024,410,164,41];
M = CRM(6);%观测值个数
N = 4096;%信号x的长度
K = 124;%信号x的稀疏度

%稀疏矩阵 x本身是稀疏的，定义稀疏矩阵为单位阵x=Psi*theta
%  Psi=dwtmtx( N,'sym9',8);
%  Psi=fft(eye(N,N))/sqrt(N);
%  Psi=dwtmtx( N,'sym9',5);
 Psi = dwtmtx(N,'db10',7); 
% Psi=dctmtx(N);
%测量矩阵为高斯矩阵
Phi = randn(M,N)/sqrt(N);
%传感矩阵 恢复矩阵(测量矩阵*正交反变换矩阵) 
A = Phi * Psi';
%得到观测向量y
y = Phi * x;
% 恢复重构信号x

    tic
        hat_y=OMP(y,A,K,N,M);
        hat_x=real(Psi'*hat_y.');           
    toc
        omp_x=hat_x;

% 绘图
figure;
   plot(omp_x,'k.-');%绘出x的恢复信号
   hold on;
   plot(x,'r');%绘出原信号x
   hold off;
   legend('OMP','Original')
   title("50psi");
%误差指标   nmse-归一化均方误差    rmse-均方根误差            
omp_nmse=norm(omp_x-x)/norm(x)
% omp_rmse=norm(omp_x-x)
% nmse=norm((x_r-x),2)/norm((x),2);    %恢复残差
%     nmse_str = sprintf('%.6f', nmse);
%     fprintf(strcat('\n OMP重构误差：',nmse_str,'\n'));
%     title(strcat('OMP重构信号',nmse_str))

%% OMP 15psi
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
%----先验条件-----------------------
M = 1024;%观测值个数
N = 4096;%信号x的长度
K = 600;%信号x的稀疏度

%稀疏矩阵 x本身是稀疏的，定义稀疏矩阵为单位阵x=Psi*theta
%  Psi=dwtmtx( N,'sym9',8);
%  Psi=fft(eye(N,N))/sqrt(N);
%  Psi=dwtmtx( N,'sym9',5);
 Psi = dwtmtx(N,'db10',7); 
% Psi=dctmtx(N);
%测量矩阵为高斯矩阵
Phi = randn(M,N)/sqrt(N);
%传感矩阵 恢复矩阵(测量矩阵*正交反变换矩阵) 
A = Phi * Psi';
%得到观测向量y
y = Phi * x;
% 恢复重构信号x

    tic
        hat_y=OMP(y,A,K,N,M);
        hat_x=real(Psi'*hat_y.');           
    toc
        omp_x=hat_x;

% 绘图
figure;
   plot(omp_x,'k.-');%绘出x的恢复信号
   hold on;
   plot(x,'r');%绘出原信号x
   hold off;
   legend('OMP','Original')
   title("15psi");
%误差指标   nmse-归一化均方误差    rmse-均方根误差            
omp_nmse=norm(omp_x-x.')/norm(x)
omp_rmse=norm(omp_x-x.')

%% OMP 5psi
clear all;
close all;
clc;
% 原信号5psi
pathname = 'D:\DDD\20230913-matlab_code\shock_data\5psi\';
filename1 = '20170106_132315(设备3)(通道3).mat';
filename2 = '20190507_144931(设备1)(通道7).mat';

filename= filename2;

load([pathname,filename],'DataMemory');
DataMemory4096 = DataMemory(1:4096,1);

x=DataMemory4096;
%----先验条件-----------------------
M = 1024;%观测值个数
N = 4096;%信号x的长度
K = 600;%信号x的稀疏度

%稀疏矩阵 x本身是稀疏的，定义稀疏矩阵为单位阵x=Psi*theta
%  Psi=dwtmtx( N,'sym9',8);
%  Psi=fft(eye(N,N))/sqrt(N);
%  Psi=dwtmtx( N,'sym9',5);
 Psi = dwtmtx(N,'db10',7); 
% Psi=dctmtx(N);
%测量矩阵为高斯矩阵
Phi = randn(M,N)/sqrt(N);
%传感矩阵 恢复矩阵(测量矩阵*正交反变换矩阵) 
A = Phi * Psi';
%得到观测向量y
y = Phi * x;
% 恢复重构信号x

    tic
        hat_y=OMP(y,A,K,N,M);
        hat_x=real(Psi'*hat_y.');           
    toc
        omp_x=hat_x;

% 绘图
figure;
   plot(omp_x,'k.-');%绘出x的恢复信号
   hold on;
   plot(x,'r');%绘出原信号x
   hold off;
   legend('OMP','Original')
   title("5psi");
%误差指标   nmse-归一化均方误差    rmse-均方根误差            
omp_nmse=norm(omp_x-x.')/norm(x)
omp_rmse=norm(omp_x-x.')