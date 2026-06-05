%%  50psi SEAMPNet-M
clc;
clear;
close all;
%%  50psi SEAMPNet-M
clc;
clear;
close all;
% 原信号50psi
pathname = 'D:\DDD\20230913-matlab_code\shock_data\50psi\';
filename = '20170106_100507(设备1)(通道4).mat';
load([pathname,filename],'DataMemory');

DataMemory4096 = DataMemory(1:4096,1);

% DUAMP-net-M重构信号 
pathname1 = 'D:\DDD\20230913-matlab_code\seampnetm-test\50psi\25\';
load([pathname1,filename],'name');
name4096 = name(1,1:4096);


%误差指标   nmse-归一化均方误差    rmse-均方根误差            
seamp_nmse = norm(name4096-DataMemory4096.')/norm(DataMemory4096)


figure;
    plot(DataMemory4096,'r');%绘出原信号x
    hold on; 
    plot(name4096,'b');%绘出x的恢复信号   
    hold off;  
    legend('50psi冲击波测试信号','SEAMPNet+重构信号')
%     legend('50psi冲击波测试信号')
    title("CR:0.25");
    xlabel('采样点(Sa)');	
	ylabel('电压(V)');

% title(fullfile(filename));



figure;
subplot(3, 1, 1)
    plot(DataMemory4096);
    legend('50psi冲击波测试信号');
     xlabel('（a）');
    ylabel('幅值');
subplot(3, 1, 2)
    plot(name4096);
    legend('SEAMPNet+重构信号');
     xlabel('(b)');
    ylabel('幅值');
subplot(3, 1, 3)
    
    plot(DataMemory4096-name4096');
    ylim([-0.001 0.001])
    ylabel('绝对误差');
    xlabel('(c)');


% title(fullfile(filename));




%%  15psi SEAMPNet-M
clc;
clear;
close all;

% 原信号50psi
pathname = 'D:\DDD\20230913-matlab_code\shock_data\15psi\';
filename1 = '20170106_132315(设备2)(通道5).mat';
filename2 = '20190507_142957(设备1)(通道1).mat';

filename= filename2;

load([pathname,filename],'DataMemory');

DataMemory4096 = DataMemory(1:4096,1);

% DUAMP-net-M重构信号 
pathname1 = 'D:\DDD\20230913-matlab_code\seampnetm-test\15psi\25\';
load([pathname1,filename],'name');
name4096 = name(1,1:4096);


%误差指标   nmse-归一化均方误差    rmse-均方根误差            
seamp_nmse = norm((name4096-DataMemory4096.'),2)/norm((DataMemory4096),2)
% duamp_rmse = norm(name4096-DataMemory4096.')

figure;
    plot(DataMemory4096,'r');%绘出原信号x
    hold on; 
    plot(name4096,'b');%绘出x的恢复信号   
    hold off;  
    legend('15psi冲击波测试信号','SEAMPNet+重构信号')
%     legend('15psi冲击波测试信号')
    title("CR:0.25");
    xlabel('采样点(Sa)');	
	ylabel('电压(V)');


figure;
subplot(3, 1, 1)
    plot(DataMemory4096);
    legend('15psi冲击波测试信号');
     xlabel('（a）');
    ylabel('幅值');
subplot(3, 1, 2)
    plot(name4096);
    legend('SEAMPNet+重构信号');
     xlabel('(b)');
    ylabel('幅值');
subplot(3, 1, 3)
    
    plot(DataMemory4096-name4096');
    ylim([-0.01 0.01])
    ylabel('绝对误差');
    xlabel('(c)');

%%  5psi SEAMPNet-M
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

% DUAMP-net-M重构信号 
pathname1 = 'D:\DDD\20230913-matlab_code\seampnetm-test\5psi\25\';
load([pathname1,filename],'name');
name4096 = name(1,1:4096);


%误差指标   nmse-归一化均方误差    rmse-均方根误差            
seamp_nmse = norm(name4096-DataMemory4096.')/norm(DataMemory4096)



figure;
    plot(DataMemory4096,'r');%绘出原信号x
    hold on; 
    plot(name4096,'b');%绘出x的恢复信号   
    hold off;  
    legend('5psi冲击波测试信号','SEAMPNet+重构信号')
%     legend('5psi冲击波测试信号')
    title("CR:0.25");
    xlabel('采样点(Sa)');	
	ylabel('电压(V)');


    figure;
subplot(3, 1, 1)
    plot(DataMemory4096);
    legend('5psi冲击波测试信号');
     xlabel('（a）');
    ylabel('幅值');
subplot(3, 1, 2)
    plot(name4096);
    legend('SEAMPNet+重构信号');
     xlabel('(b)');
    ylabel('幅值');
subplot(3, 1, 3)
    
    plot(DataMemory4096-name4096');
    ylim([-0.001 0.001])
    ylabel('绝对误差');
    xlabel('(c)');
