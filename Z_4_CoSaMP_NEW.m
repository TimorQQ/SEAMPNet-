%%  CoSaMP 
clear all;
close all;
clc;

%% CoSaMP 50psi
clear all;
close all;
clc;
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
CRM=[2048,1639,1229,820,410,164,41];
M = CRM(4);%观测值个数
N = 4096;%信号x的长度
K = 160;%信号x的稀疏度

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

% TNT=5;
% Time=0;
% Nmse=0;
% for cnt=1:TNT
%     cnt
%     t1=clock;
% 
%     theta = CS_CoSaMP( y,A,K );  
%     x_r = Psi'* theta;% x=Psi * theta  
%     t2=clock;
%     Time = Time + etime(t2,t1);
%     CoSaMP_x=x_r;
%     Nmse = Nmse+norm(CoSaMP_x-x)/norm(x);
% end
% Time = Time/TNT
% Nmse =Nmse/TNT




% 恢复重构信号x
tic %开始计时 
    theta = CS_CoSaMP( y,A,K );  
    x_r = Psi'* theta;% x=Psi * theta  
toc %计时结束 
    CoSaMP_x = x_r;
    figure; 
    plot(x,'r');%绘出原信号x 
    hold on; 
    plot(CoSaMP_x,'b');%绘出x的恢复信号  
    hold off;  
    legend('50psi Shock wave test signal','CoSaMP Reconstructed signal')
    title("CR:0.2");
    xlabel('Sampling point(Sa)');	
	ylabel('voltage(V)');
% figure;  
%     plot(CoSaMP_x,'b');%绘出x的恢复信号  
%     hold on;  
%     plot(x,'r');%绘出原信号x  
%     hold off;  
%     legend('CoSaMP','Original')
%     title("50psi");
% 误差指标   nmse-归一化均方误差    rmse-均方根误差            
% CoSaMP_nmse=norm(CoSaMP_x-x)/norm(x)
% CoSaMP_rmse=norm(CoSaMP_x-x)

%     
%     legend('50psi冲击波测试信号','CoSaMP重构信号')  
%     title("CR:0.2");
%     xlabel('采样点(Sa)');	
% 	ylabel('电压(V)');


%% CoSaMP 15psi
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

%-------先验信息-------
%观测值个数 
% 0.5:2048
% 0.4:1639
% 0.3:1229
% 0.25:1024
% 0.1:410
% 0.04:164
% 0.01:41
CRM=[2048,1639,1229,820,410,164,41];
M = CRM(1);%观测值个数
N = 4096;%信号x的长度
K = 170;%信号x的稀疏度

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



% TNT=5;
% Time=0;
% Nmse=0;
% for cnt=1:TNT
%     cnt
%     t1=clock;
% 
%     theta = CS_CoSaMP( y,A,K );  
%     x_r = Psi'* theta;% x=Psi * theta  
%     t2=clock;
%     Time = Time + etime(t2,t1);
%     CoSaMP_x=x_r;
%     Nmse = Nmse+norm(CoSaMP_x-x)/norm(x);
% end
% Time = Time/TNT
% Nmse =Nmse/TNT

% 恢复重构信号x
tic %开始计时 
    theta = CS_CoSaMP( y,A,K );  
    x_r = Psi'* theta;% x=Psi * theta  
toc %计时结束 
    CoSaMP_x = x_r;
    figure; 
    plot(x,'r');%绘出原信号x 
    hold on; 
    plot(CoSaMP_x,'b');%绘出x的恢复信号  
    hold off;  
    legend('15psi Shock wave test signal','CoSaMP Reconstructed signal')
    title("CR:0.5");
    xlabel('Sampling point(Sa)');	
	ylabel('voltage(V)');
% 
% % 恢复重构信号x
% tic %开始计时 
%     theta = CS_CoSaMP( y,A,K );  
%     x_r = Psi'* theta;% x=Psi * theta  
% toc %计时结束 
%     CoSaMP_x = x_r;
% figure;  
% %     plot(CoSaMP_x,'b');%绘出x的恢复信号  
% %     hold on;  
% %     plot(x,'r');%绘出原信号x  
% %     hold off;  
% %     legend('CoSaMP','Original')  
% %     title("15psi");
% 
%     plot(x,'r');%绘出原信号x
%     hold on; 
%     plot(CoSaMP_x,'b');%绘出x的恢复信号   
%     hold off;  
%     legend('15psi冲击波测试信号','CoSaMP重构信号')
%     title("CR:0.5");
%     xlabel('采样点(Sa)');	
% 	ylabel('电压(V)');
% %误差指标   nmse-归一化均方误差    rmse-均方根误差            
% CoSaMP_nmse=norm(CoSaMP_x-x)/norm(x)
% % CoSaMP_rmse=norm(CoSaMP_x-x)

%% CoSaMP 5psi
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

%-------先验信息-------
%观测值个数 
% 0.5:2048
% 0.4:1639
% 0.3:1229
% 0.25:1024
% 0.1:410
% 0.04:164
% 0.01:41
CRM=[2048,1639,1229,820,410,164,41];
M = CRM(3);%观测值个数
N = 4096;%信号x的长度
K = 410;%信号x的稀疏度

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


% TNT=5;
% Time=0;
% Nmse=0;
% for cnt=1:TNT
%     cnt
%     t1=clock;
% 
%     theta = CS_CoSaMP( y,A,K );  
%     x_r = Psi'* theta;% x=Psi * theta  
%     t2=clock;
%     Time = Time + etime(t2,t1);
%     CoSaMP_x=x_r;
%     Nmse = Nmse+norm(CoSaMP_x-x)/norm(x);
% end
% Time = Time/TNT
% Nmse =Nmse/TNT

% 恢复重构信号x
tic %开始计时 
    theta = CS_CoSaMP( y,A,K );  
    x_r = Psi'* theta;% x=Psi * theta  
toc %计时结束 
    CoSaMP_x = x_r;
    figure; 
    plot(x,'r');%绘出原信号x 
    hold on; 
    plot(CoSaMP_x,'b');%绘出x的恢复信号  
    hold off;  
    legend('5psi Shock wave test signal','CoSaMP Reconstructed signal')
    title("CR:0.3");
    xlabel('Sampling point(Sa)');	
	ylabel('voltage(V)');


% % 恢复重构信号x
% tic %开始计时 
%     theta = CS_CoSaMP( y,A,K );  
%     x_r = Psi'* theta;% x=Psi * theta  
% toc %计时结束 
%     CoSaMP_x = x_r;
% figure;  
%      plot(x,'r');%绘出原信号x
%     hold on; 
%     plot(CoSaMP_x,'b');%绘出x的恢复信号   
%     hold off;  
%     legend('5psi冲击波测试信号','CoSaMP重构信号')
%     title("CR:0.3");
%     xlabel('采样点(Sa)');	
% 	ylabel('电压(V)');
% %误差指标   nmse-归一化均方误差    rmse-均方根误差            
% CoSaMP_nmse=norm(CoSaMP_x-x)/norm(x)
% % CoSaMP_rmse=norm(CoSaMP_x-x)