%%  
clc;
clear;
close all;
%%  50psi 
clc;
clear;
close all;

% 原信号50psi
pathname50 = 'D:\DDD\20230913-matlab_code\shock_data\50psi\';
% filename50psi1 = '20170106_100507(设备1)(通道4).mat';%优点难看
filename50psi2 = '20190507_091628(设备1)(通道0).mat';
filename50psi= filename50psi2;
load([pathname50,filename50psi],'DataMemory');
Data50psi4096 = DataMemory(1:4096,1);

% 原信号15psi
pathname15 = 'D:\DDD\20230913-matlab_code\shock_data\15psi\';
filename15psi1 = '20170106_132315(设备2)(通道5).mat';
filename15psi2 = '20190507_142957(设备1)(通道1).mat';
filename15psi= filename15psi2;
load([pathname15,filename15psi],'DataMemory');
Data15psi4096 = DataMemory(1:4096,1);

% 原信号5psi
pathname5 = 'D:\DDD\20230913-matlab_code\shock_data\5psi\';
filename5psi1 = '20170106_132315(设备3)(通道3).mat';
filename5psi2 = '20190507_144931(设备1)(通道7).mat';
filename5psi= filename5psi2;
load([pathname5,filename5psi],'DataMemory');
Data5psi4096 = DataMemory(1:4096,1);


%画出原信号
figure;
subplot(3, 1, 1)
    plot(Data50psi4096);
    legend('50psi传感器信号');
    ylabel('幅值');
subplot(3, 1, 2)
    plot(Data15psi4096);
    legend('15psi传感器信号');
    ylabel('幅值');
subplot(3, 1, 3)
    plot(Data5psi4096);
    legend('5psi传感器信号');
    ylabel('幅值');
    xlabel('点数');

%开始归一化
% 50psi
minData50psi4096=min(Data50psi4096);
maxData50psi4096=max(Data50psi4096);
guiy_Data50psi4096=(Data50psi4096-minData50psi4096)/(maxData50psi4096-minData50psi4096);
% 15psi
minData15psi4096=min(Data15psi4096);
maxData15psi4096=max(Data15psi4096);
guiy_Data15psi4096=(Data15psi4096-minData15psi4096)/(maxData15psi4096-minData15psi4096);
% 5psi
minData5psi4096=min(Data5psi4096);
maxData5psi4096=max(Data5psi4096);
guiy_Data5psi4096=(Data5psi4096-minData5psi4096)/(maxData5psi4096-minData5psi4096);

%画出归一化后信号
figure;
subplot(3, 1, 1)
    plot(guiy_Data50psi4096);
    legend('50psi传感器信号');
    ylabel('归一化幅值');
subplot(3, 1, 2)
    plot(guiy_Data15psi4096);
    legend('15psi传感器信号');
    ylabel('归一化幅值');
subplot(3, 1, 3)
    plot(guiy_Data5psi4096);
    legend('5psi传感器信号');
    ylabel('归一化幅值');
    xlabel('点数');

%小波基稀疏表示
N=4096;
% Psi = dwtmtx(N,'db10',7); 
Psi=dctmtx(N);
db10Data50psi4096=Psi*guiy_Data50psi4096;
db10Data15psi4096=Psi*guiy_Data15psi4096;
db10Data5psi4096=Psi*guiy_Data5psi4096;

figure;
subplot(3, 2, 1)
    plot(db10Data50psi4096);
    legend('50psi传感器信号');
    ylabel('幅值');
subplot(3, 2, 3)
    plot(db10Data15psi4096);
    legend('15psi传感器信号');
    ylabel('幅值');
subplot(3, 2, 5)
    plot(db10Data5psi4096);
    legend('5psi传感器信号');
    ylabel('幅值');
    xlabel('点数');

%稀疏度测试
X_db10Data50psi4096=sort(abs(db10Data50psi4096),'descend');
X_db10Data15psi4096=sort(abs(db10Data15psi4096),'descend');
X_db10Data5psi4096=sort(abs(db10Data5psi4096),'descend');
% figure;
subplot(3, 2, 2)
    plot(X_db10Data50psi4096);
    legend('50psi传感器信号');
    ylabel('幅值');
subplot(3, 2, 4)
    plot(X_db10Data15psi4096);
    legend('15psi传感器信号');
    ylabel('幅值');
subplot(3, 2, 6)
    plot(X_db10Data5psi4096);
    legend('5psi传感器信号');
    ylabel('幅值');
    xlabel('点数');



%%




%%FFT
clc;
clear;
close all;

% 原信号50psi
pathname50 = 'D:\DDD\20230913-matlab_code\shock_data\50psi\';
% filename50psi1 = '20170106_100507(设备1)(通道4).mat';%优点难看
filename50psi2 = '20190507_091628(设备1)(通道0).mat';
filename50psi= filename50psi2;
load([pathname50,filename50psi],'DataMemory');
Data50psi4096 = DataMemory(1:4096,1);

% 原信号15psi
pathname15 = 'D:\DDD\20230913-matlab_code\shock_data\15psi\';
filename15psi1 = '20170106_132315(设备2)(通道5).mat';
filename15psi2 = '20190507_142957(设备1)(通道1).mat';
filename15psi= filename15psi2;
load([pathname15,filename15psi],'DataMemory');
Data15psi4096 = DataMemory(1:4096,1);

% 原信号5psi
pathname5 = 'D:\DDD\20230913-matlab_code\shock_data\5psi\';
filename5psi1 = '20170106_132315(设备3)(通道3).mat';
filename5psi2 = '20190507_144931(设备1)(通道7).mat';
filename5psi= filename5psi2;
load([pathname5,filename5psi],'DataMemory');
Data5psi4096 = DataMemory(1:4096,1);


%画出原信号
figure;
subplot(3, 1, 1)
    plot(Data50psi4096);
    legend('50psi传感器信号');
    ylabel('幅值');
subplot(3, 1, 2)
    plot(Data15psi4096);
    legend('15psi传感器信号');
    ylabel('幅值');
subplot(3, 1, 3)
    plot(Data5psi4096);
    legend('5psi传感器信号');
    ylabel('幅值');
    xlabel('点数');

%开始归一化
% 50psi
minData50psi4096=min(Data50psi4096);
maxData50psi4096=max(Data50psi4096);
guiy_Data50psi4096=(Data50psi4096-minData50psi4096)/(maxData50psi4096-minData50psi4096);
% 15psi
minData15psi4096=min(Data15psi4096);
maxData15psi4096=max(Data15psi4096);
guiy_Data15psi4096=(Data15psi4096-minData15psi4096)/(maxData15psi4096-minData15psi4096);
% 5psi
minData5psi4096=min(Data5psi4096);
maxData5psi4096=max(Data5psi4096);
guiy_Data5psi4096=(Data5psi4096-minData5psi4096)/(maxData5psi4096-minData5psi4096);

%画出归一化后信号
figure;
subplot(3, 2, 1)
    plot(guiy_Data50psi4096);
    legend('50psi传感器信号');
    ylabel('归一化幅值');
subplot(3, 2, 3)
    plot(guiy_Data15psi4096);
    legend('15psi传感器信号');
    ylabel('归一化幅值');
subplot(3, 2, 5)
    plot(guiy_Data5psi4096);
    legend('5psi传感器信号');
    ylabel('归一化幅值');
    xlabel('点数');

%小波基稀疏表示
N=4096;
% %稀疏矩阵 x本身是稀疏的，定义稀疏矩阵为单位阵x=Psi*theta
% %  Psi=dwtmtx( N,'sym9',8);
%  Psi=fft(eye(N,N))/sqrt(N);
% %  Psi=dwtmtx( N,'sym9',5);
% % Psi = dwtmtx(N,'db10',7); 
% % Psi = dwtmtx(N,'db10',7); 
% db10Data50psi4096=real(Psi*guiy_Data50psi4096);
% db10Data15psi4096=real(Psi*guiy_Data15psi4096);
% db10Data5psi4096=real(Psi*guiy_Data5psi4096);

%稀疏矩阵 x本身是稀疏的，定义稀疏矩阵为单位阵x=Psi*theta
%  Psi=dwtmtx( N,'sym9',8);
 Psi=fft(eye(N,N))/sqrt(N);
%  Psi=dwtmtx( N,'sym9',5);
% Psi = dwtmtx(N,'db10',7); 
% Psi = dwtmtx(N,'db10',7); 
db10Data50psi4096=real(Psi*guiy_Data50psi4096);
db10Data15psi4096=real(Psi*guiy_Data15psi4096);
db10Data5psi4096=real(Psi*guiy_Data5psi4096);

figure;
subplot(3, 2, 1)
    plot(db10Data50psi4096);
    legend('50psi传感器信号');
    ylabel('幅值');
subplot(3, 2, 3)
    plot(db10Data15psi4096);
    legend('15psi传感器信号');
    ylabel('幅值');
subplot(3, 2, 5)
    plot(db10Data5psi4096);
    legend('5psi传感器信号');
    ylabel('幅值');
    xlabel('点数');

%稀疏度测试
X_db10Data50psi4096=sort(abs(db10Data50psi4096),'descend');
X_db10Data15psi4096=sort(abs(db10Data15psi4096),'descend');
X_db10Data5psi4096=sort(abs(db10Data5psi4096),'descend');
% figure;
subplot(3, 2, 2)
    plot(X_db10Data50psi4096);
    legend('50psi传感器信号');
    ylabel('幅值');
subplot(3, 2, 4)
    plot(X_db10Data15psi4096);
    legend('15psi传感器信号');
    ylabel('幅值');
subplot(3, 2, 6)
    plot(X_db10Data5psi4096);
    legend('5psi传感器信号');
    ylabel('幅值');
    xlabel('点数');

%%
% M = 1024;%观测值个数
% N = 4096;%信号x的长度
% K = 124;%信号x的稀疏度
%归一化冲击波信号
% p=DataMemory4096;
% N=length(DataMemory4096);    %  信号长度
% minp=min(p);
% maxp=max(p);
% guiyip=(p-minp)/(maxp-minp);
% figure;
% subplot(3, 1, 1)
% plot(guiyip);
% axis([0,4096,0,1.1]);
%  legend('50psi传感器信号')
% % title("50psi");
% ylabel('归一化幅值');
% % xlabel('点数');



%稀疏矩阵 x本身是稀疏的，定义稀疏矩阵为单位阵x=Psi*theta
%  Psi=dwtmtx( N,'sym9',8);
%  Psi=fft(eye(N,N))/sqrt(N);
%  Psi=dwtmtx( N,'sym9',5);
% Psi = dwtmtx(N,'db10',7); 
% 
% xishu_sign=Psi*DataMemory4096;
% figure;
% plot(xishu_sign);


% % 傅里叶变换
% p=DataMemory4096;
% N=length(DataMemory4096);    %  信号长度
% y_fft=fft(p,N);
% y_fft=abs(y_fft);%取绝对值


% Fs=2e6;
% N=length(DataMemory4096);    %  信号长度
% p=DataMemory4096;
% Ts=1:N;   %  采样序列
% Ts2=1:N/2+1;
% %理想冲击波信号傅里叶变换
% y_fft=fft(p,N);
% figure
% plot(Ts,y_fft);
% title('FFT');
% %理想冲击波信号傅里叶变换后取绝对值
% figure
% plot(Ts,abs(y_fft));
% title('FFTabs(y_fft)');
% %理想冲击波信号傅里叶变换后取绝对值后取一半
% y_fft=abs(y_fft);
% y_fft=y_fft';
% y_fft2=y_fft(1,Ts2);
% figure
% x_fft_fs=Fs/N;
% X_fft=linspace(0,x_fft_fs*(N/2+1),(N/2+1));
% % X_fft=0:x_fft_fs*N/2;
% plot(X_fft,abs(y_fft2));
% title('频域')
% % 稀疏度
% y_fft3=sort(y_fft,'descend');
% figure
% plot(Ts,y_fft3);
% title('稀疏度');


%%  15psi DUAMP-Net
clc;
clear;
close all;

% 原信号15psi
pathname = 'D:\DDD\20230913-matlab_code\shock_data\15psi\';
filename1 = '20170106_132315(设备2)(通道5).mat';
filename2 = '20190507_142957(设备1)(通道1).mat';

filename= filename2

load([pathname,filename],'DataMemory');

DataMemory4096 = DataMemory(1:4096,1);

% DUAMP-net-M重构信号 
pathname1 = 'D:\DDD\20230913-matlab_code\duampnet-test\15psi\25\';
load([pathname1,filename],'name');
name4096 = name(1,1:4096);

% 
% %误差指标   nmse-归一化均方误差    rmse-均方根误差            
% duamp_nmse = norm(name4096-DataMemory4096.')/norm(DataMemory4096)
% duamp_rmse = norm(name4096-DataMemory4096.')

figure;
% plot(name4096,'r');
% hold on
plot(DataMemory4096,'b'); 
% legend('DUAMP-Net','Orign');
title("15psi");
% title(fullfile(filename));

N=4096;
Ts=1:N;   %  采样序列
Ts2=1:N/2+1;


y_fft=fft(DataMemory4096,N);
y_fft=abs(y_fft);
y_fft= y_fft';
y_fft2=y_fft(1,Ts2);
figure
plot(Ts2,abs(y_fft2));
title('FFTabs(y_fft/2)')


%%  5psi DUAMP-Net-M
clc;
clear;
close all;

% 原信号5psi
pathname = 'D:\DDD\20230913-matlab_code\shock_data\5psi\';
filename1 = '20170106_132315(设备3)(通道3).mat';
filename2 = '20190507_144931(设备1)(通道7).mat';

filename= filename2

load([pathname,filename],'DataMemory');

DataMemory4096 = DataMemory(1:4096,1);

% DUAMP-net重构信号 
pathname1 = 'D:\DDD\20230913-matlab_code\duampnet-test\5psi\25\';
load([pathname1,filename],'name');
name4096 = name(1,1:4096);


% %误差指标   nmse-归一化均方误差    rmse-均方根误差            
% duamp_nmse = norm(name4096-DataMemory4096.')/norm(DataMemory4096)
% duamp_rmse = norm(name4096-DataMemory4096.')

figure;
% plot(name4096,'r');
% hold on
plot(DataMemory4096,'b'); 
% legend('DUAMP-Net','Orign');
title("5psi");
% title(fullfile(filename));

N=4096;
Ts=1:N;   %  采样序列
Ts2=1:N/2+1;


y_fft=fft(DataMemory4096,N);
y_fft=abs(y_fft);
y_fft= y_fft';
y_fft2=y_fft(1,Ts2);
figure
plot(Ts2,abs(y_fft2));
title('FFTabs(y_fft/2)')