%%  50psi SSDCSNet
clc;
clear;
close all;
%%  50psi SSDCSNet
clc;
clear;
close all;
% 原信号50psi
pathname = 'D:\DDD\20230913-matlab_code\shock_data\50psi\';
filename = '20170106_100507(设备1)(通道4).mat';
load([pathname,filename],'DataMemory');

DataMemory4096 = DataMemory(1:4096,1);

% DUAMP-net重构信号 
pathname1 = 'D:\DDD\20230913-matlab_code\LW4_SSDCS_test\50psi\10\';
load([pathname1,filename],'name');
name4096 = name(1,1:4096);


%误差指标   nmse-归一化均方误差    rmse-均方根误差            
duamp_nmse = norm(name4096-DataMemory4096.')/norm(DataMemory4096)
% duamp_rmse = norm(name4096-DataMemory4096.')

figure;

    plot(DataMemory4096,'r');%绘出原信号x
    hold on; 
    plot(name4096,'b');%绘出x的恢复信号   
    hold off;  
    legend('50psi冲击波测试信号','SSEAMPNet重构信号')
%      legend('50psi冲击波测试信号');
    title("CR:0.1");
    xlabel('采样点(Sa)');	
	ylabel('电压(V)');
% plot(name4096,'r');
% hold on
% plot(DataMemory4096,'b'); 
% legend('SSDCSNet','Orign');
% title("50psi");
% title(fullfile(filename));


%%  15psi SSDCSNet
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
% pathname1 = 'D:\DDD\20230913-matlab_code\duampnet-test\15psi\20\';
pathname1 = 'D:\DDD\20230913-matlab_code\LW4_SSDCS_test\15psi\50\';
load([pathname1,filename],'name');
name4096 = name(1,1:4096);


% %误差指标   nmse-归一化均方误差    rmse-均方根误差            
% duamp_nmse = norm(name4096-DataMemory4096.')/norm(DataMemory4096)
% duamp_rmse = norm(name4096-DataMemory4096.')

figure;
    plot(DataMemory4096,'r');%绘出原信号x
    hold on; 
    plot(name4096,'b');%绘出x的恢复信号   
    hold off;  
%     legend('15psi冲击波测试信号','SSDCSNet重构信号')
    legend('15psi冲击波测试信号','SSEAMPNet重构信号')
    title("CR:0.5");
    xlabel('采样点(Sa)');	
	ylabel('电压(V)');
% title(fullfile(filename));


%%  5psi SSDCSNet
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
% pathname1 = 'D:\DDD\20230913-matlab_code\duampnet-test\5psi\50\';
pathname1 = 'D:\DDD\20230913-matlab_code\LW4_SSDCS_test\5psi\30\';
load([pathname1,filename],'name');
name4096 = name(1,1:4096);


%误差指标   nmse-归一化均方误差    rmse-均方根误差            
duamp_nmse = norm(name4096-DataMemory4096.')/norm(DataMemory4096)
duamp_rmse = norm(name4096-DataMemory4096.')

figure;
    plot(DataMemory4096,'r');%绘出原信号x
    hold on; 
    plot(name4096,'b');%绘出x的恢复信号   
    hold off;  
    legend('5psi冲击波测试信号','SSEAMPNet重构信号')
%     legend('5psi冲击波测试信号','DUAMPNet重构信号')
    title("CR:0.3");
    xlabel('采样点(Sa)');	
	ylabel('电压(V)');
% title(fullfile(filename));