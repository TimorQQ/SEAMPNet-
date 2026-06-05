%%  50psi SEAMPNet
clc;
clear;
close all;
%%  50psi SEAMPNet


% 原信号50psi
% 原信号50psi
pathname = 'E:\1.个人资料相关文件\20260420-小论文相关\小论文7\20230913-matlab_code(1)\20230913-matlab_code\shock_data\50psi\';
filename = '20170106_100507(设备1)(通道4).mat';
load([pathname,filename],'DataMemory');
DataMemory4096 = DataMemory(1:4096,1);

% SEAMPNet重构信号 
pathname1 = 'E:\1.个人资料相关文件\20260420-小论文相关\小论文7\20230913-matlab_code(1)\20230913-matlab_code\seampnet-test\50psi\30\';
load([pathname1,filename],'name');
name4096 = name(1,1:4096);

% 50psi 去基线，使曲线基线在0附近
DataMemory4096_zero = DataMemory4096 - mean(DataMemory4096);
name4096_zero = name4096 - mean(name4096);

% 误差指标
seamp_nmse = norm(name4096_zero - DataMemory4096_zero.') / norm(DataMemory4096_zero)

figure(1);
plot(name4096_zero,'r');
hold on
plot(DataMemory4096_zero,'b'); 
legend('SEAMPNet','Origin');
title("50psi");
xlabel("采样点");
ylabel("采集电压");
hold off
% title(fullfile(filename));


%%  15psi SEAMPNet
clc;
clear;

% 原信号15psi
pathname = 'E:\1.个人资料相关文件\20260420-小论文相关\小论文7\20230913-matlab_code(1)\20230913-matlab_code\shock_data\15psi\';
filename1 = '20170106_132315(设备2)(通道5).mat';
filename2 = '20190507_142957(设备1)(通道1).mat';

filename= filename2

load([pathname,filename],'DataMemory');

DataMemory4096 = DataMemory(1:4096,1);

% SEAMPNet重构信号 
pathname1 = 'E:\1.个人资料相关文件\20260420-小论文相关\小论文7\20230913-matlab_code(1)\20230913-matlab_code\seampnet-test\15psi\25\';
load([pathname1,filename],'name');
name4096 = name(1,1:4096);


%误差指标   nmse-归一化均方误差    rmse-均方根误差            
duamp_nmse = norm(name4096-DataMemory4096.')/norm(DataMemory4096)
duamp_rmse = norm(name4096-DataMemory4096.')

figure(2);
plot(name4096,'r');
hold on
plot(DataMemory4096,'b'); 
legend('SEAMPNet','Orign');
title("15psi");
xlabel("采样点");
ylabel("采集电压");
hold off

% title(fullfile(filename));


%%  5psi SEAMPNet
clc;
clear;

% 原信号5psi
pathname = 'E:\1.个人资料相关文件\20260420-小论文相关\小论文7\20230913-matlab_code(1)\20230913-matlab_code\shock_data\5psi\';
filename1 = '20170106_132315(设备3)(通道3).mat';
filename2 = '20190507_144931(设备1)(通道7).mat';

filename= filename2

load([pathname,filename],'DataMemory');

DataMemory4096 = DataMemory(1:4096,1);

% SEAMPNet重构信号 
pathname1 = 'E:\1.个人资料相关文件\20260420-小论文相关\小论文7\20230913-matlab_code(1)\20230913-matlab_code\seampnet-test\5psi\25\';
load([pathname1,filename],'name');
name4096 = name(1,1:4096);


%误差指标   nmse-归一化均方误差    rmse-均方根误差            
seamp_nmse = norm(name4096-DataMemory4096.')/norm(DataMemory4096)
seamp_rmse = norm(name4096-DataMemory4096.')

figure(3);
plot(name4096,'r');
hold on
plot(DataMemory4096,'b'); 
legend('SEAMPNet','Orign');
title("5psi");
xlabel("采样点");
ylabel("采集电压");
hold off
% title(fullfile(filename));