%% 清除运行历史
clc;
clear;
close all;

%% 第3章 50psi重构误差对比图
clc;
clear;
close all;

S = ['-ks';'-ko';'-yd';'-gv';'-b*';'-r.';'-rx';'-r+'];
% S = ['-rs';'-kp';'-b*';'-mv';'-gd';'-kx';'-k+';'-ko'];

x_table=[0.01,0.04,0.1,0.25,0.3,0.4,0.5];

% %-----50PSI--------------------------
y_stomp_nmse=[1,1,0.5132,0.0364,0.0311,0.0235,0.0185];
y_swomp_nmse=[1,0.6598,0.0628,0.0242,0.0207,0.0176,0.0146];
y_amp_net_9_nmse=[0.2238,0.0816,0.0493,0.0209,0.0166,0.0119,0.0105];
y_amp_net_9_m_nmse=[0.0859	0.0447	0.0248	0.0071	0.0058	0.0045	0.0029];


figure;
    plot(x_table,y_stomp_nmse,S(1,:));
    hold on;
    plot(x_table,y_swomp_nmse,S(4,:));
    hold on;
%     plot(x_table,y_amp_net_9_nmse,S(5,:));
%     hold on;
    plot(x_table,y_amp_net_9_m_nmse,S(6,:));
    hold off;

%     legend('STOMP','SWOMP','DUAMP-Net','DUAMP-Net-M');
    legend('STOMP','SWOMP','DUAMPNet-M');
    xlabel('CR:M/N');
    ylabel('NMSE');
    title('50psi(N=4096)(phi:Gaussian)(psi:dwt)');

%局部放大图中的信息
    axes('position',[0.5,0.3,0.37,0.4]);
    plot(x_table(3:7),y_stomp_nmse(3:7),S(1,:));
    hold on;
    plot(x_table(3:7),y_swomp_nmse(3:7),S(4,:));
    hold on;
%     plot(x_table(3:7),y_amp_net_9_nmse(3:7),S(5,:));
%     hold on;
    plot(x_table(3:7),y_amp_net_9_m_nmse(3:7),S(6,:));
    hold off;

    axis([0.2,0.52,0,0.05]);

%% 第3章 50psi重构时间对比图
clc;
clear;
close all;

S = ['-ks';'-ko';'-yd';'-gv';'-b*';'-r.';'-rx';'-r+'];
x_table=[0.01,0.04,0.1,0.25,0.3,0.4,0.5];
% %-----50PSI--------------------------
y_stomp_nmse=[0.006	0.007	0.0280	0.0480	0.05	0.064	0.0910];
y_swomp_nmse=[0.007	0.007	0.0250	0.0610	0.061	0.082	0.0980];
y_amp_net_9_nmse=[0.2421	0.0176	0.0179	0.0180	0.0176	0.0172	0.0175];
y_amp_net_9_m_nmse=[0.2378	0.0172	0.0172	0.0171	0.0173	0.0170	0.0174];

figure;
    plot(x_table,y_stomp_nmse,S(1,:));
    hold on;
    plot(x_table,y_swomp_nmse,S(4,:));
    hold on;
%     plot(x_table,y_amp_net_9_nmse,S(5,:));
%     hold on;
    plot(x_table,y_amp_net_9_m_nmse,S(6,:));
    hold off;

%     legend('STOMP','SWOMP','DUAMP-Net','DUAMP-Net-M');
    legend('STOMP','SWOMP','DUAMPNet-M');
    xlabel('CR:M/N');
    ylabel('Time(s)');
    title('50psi(N=4096)(phi:Gaussian)(psi:dwt)');




%% 第3章 15psi重构误差对比图  
clc;
clear;
close all;

S = ['-ks';'-ko';'-yd';'-gv';'-b*';'-r.';'-rx';'-r+'];
% S = ['-rs';'-kp';'-b*';'-mv';'-gd';'-kx';'-k+';'-ko'];
x_table=[0.01,0.04,0.1,0.25,0.3,0.4,0.5];
y_stomp_nmse=[1	1	0.4249	0.0964	0.0738	0.0492	0.0357];
y_swomp_nmse=[1	0.5848	0.1127	0.0742	0.0489	0.0393	0.0303];
y_amp_net_9_nmse=[0.2696	0.1706	0.1121	0.0643	0.0481	0.0383	0.0237];
y_amp_net_9_m_nmse=[0.2564	0.1139	0.0593	0.0471	0.0390	0.0292	0.0029];

figure;
    plot(x_table,y_stomp_nmse,S(1,:));
    hold on;
    plot(x_table,y_swomp_nmse,S(4,:));
    hold on;
%     plot(x_table,y_amp_net_9_nmse,S(5,:));
%     hold on;
    plot(x_table,y_amp_net_9_m_nmse,S(6,:));
    hold off;

%     legend('STOMP','SWOMP','DUAMP-Net','DUAMP-Net-M');
    legend('STOMP','SWOMP','DUAMPNet-M');

    xlabel('CR:M/N');
    ylabel('NMSE');
    title('15psi(N=4096)(phi:Gaussian)(psi:dwt)');

    % 局部放大图中的信息
    axes('position',[0.5,0.3,0.37,0.4]);
    plot(x_table(3:7),y_stomp_nmse(3:7),S(1,:));
    hold on;
    plot(x_table(3:7),y_swomp_nmse(3:7),S(4,:));
    hold on;
%     plot(x_table(3:7),y_amp_net_9_nmse(3:7),S(5,:));
%     hold on;
    plot(x_table(3:7),y_amp_net_9_m_nmse(3:7),S(6,:));
    hold off;

    axis([0.2,0.52,0,0.2]);

%% 第3章 15psi重构时间对比图
clc;
clear;
close all;

S = ['-ks';'-ko';'-yd';'-gv';'-b*';'-r.';'-rx';'-r+'];
x_table=[0.01,0.04,0.1,0.25,0.3,0.4,0.5];
% %-----15PSI--------------------------
y_stomp_nmse=[0.013	0.007	0.025	0.0250	0.026	0.048	0.0930];
y_swomp_nmse=[0.007	0.007	0.020	0.0610	0.103	0.090	0.0820];
y_amp_net_9_nmse=[0.2421	0.0176	0.0173	0.0170	0.0172	0.0170	0.0172];
y_amp_net_9_m_nmse=[0.3061	0.0213	0.0249	0.0240	0.0247	0.0193	0.0264];

figure;
    plot(x_table,y_stomp_nmse,S(1,:));
    hold on;
    plot(x_table,y_swomp_nmse,S(4,:));
    hold on;
%     plot(x_table,y_amp_net_9_nmse,S(5,:));
%     hold on;
    plot(x_table,y_amp_net_9_m_nmse,S(6,:));
    hold off;
%     legend('STOMP','SWOMP','DUAMP-Net','DUAMP-Net-M');
    legend('STOMP','SWOMP','DUAMPNet-M');

    xlabel('CR:M/N');
    ylabel('Time(s)');
    title('15psi(N=4096)(phi:Gaussian)(psi:dwt)');


%% 第3章 5psi重构误差对比图
clc;
clear;
close all;

S = ['-ks';'-ko';'-yd';'-gv';'-b*';'-r.';'-rx';'-r+'];
% S = ['-rs';'-kp';'-b*';'-mv';'-gd';'-kx';'-k+';'-ko'];

x_table=[0.01,0.04,0.1,0.25,0.3,0.4,0.5];
%-----5PSI--------------------------
y_stomp_nmse=[1	1	0.6732	0.5285	0.4874	0.2525	0.1080];
y_swomp_nmse=[1	0.7062	0.9461	0.2849	0.2175	0.1258	0.1370];
y_amp_net_9_nmse=[0.5335	0.2485	0.1074	0.024	0.0120	0.0046	0.0026];
y_amp_net_9_m_nmse=[0.3556	0.1504	0.0479	0.0032	0.0016	0.0008	0.0004];

figure;
    plot(x_table,y_stomp_nmse,S(1,:));
    hold on;
    plot(x_table,y_swomp_nmse,S(4,:));
    hold on;
%     plot(x_table,y_amp_net_9_nmse,S(5,:));
%     hold on;
    plot(x_table,y_amp_net_9_m_nmse,S(6,:));
    hold off;

%     legend('STOMP','SWOMP','DUAMP-Net','DUAMP-Net-M');
    legend('STOMP','SWOMP','DUAMPNet-M');
    xlabel('CR:M/N');
    ylabel('NMSE');
    title('5psi(N=4096)(phi:Gaussian)(psi:dwt)');

%局部放大图中的信息
%     axes('position',[0.5,0.3,0.37,0.4]);
%     plot(x_table(3:7),y_stomp_nmse(3:7),S(1,:));
%     hold on;
%     plot(x_table(3:7),y_swomp_nmse(3:7),S(4,:));
%     hold on;
%     plot(x_table(3:7),y_amp_net_9_nmse(3:7),S(5,:));
%     hold on;
%     plot(x_table(3:7),y_amp_net_9_m_nmse(3:7),S(6,:));
%     hold off;
% 
%     axis([0.2,0.52,0,0.05]);
%% 第3章 5psi重构时间对比图
clc;
clear;
close all;

S = ['-ks';'-ko';'-yd';'-gv';'-b*';'-r.';'-rx';'-r+'];
x_table=[0.01,0.04,0.1,0.25,0.3,0.4,0.5];
%-----5PSI--------------------------
y_stomp_nmse=[0.008	0.015	0.028	0.0350	0.038	0.2269	0.2330];
y_swomp_nmse=[0.008	0.014	0.021	0.1790	0.1890	0.1940	0.2280];
% y_amp_net_9_nmse=[0.2445	0.0176	0.0173	0.0170	0.0172	0.0170	0.0172];
y_amp_net_9_m_nmse=[0.3061	0.0213	0.0249	0.0240	0.0247	0.0193	0.0264];

figure;
    plot(x_table,y_stomp_nmse,S(1,:));
    hold on;
    plot(x_table,y_swomp_nmse,S(4,:));
    hold on;
%     plot(x_table,y_amp_net_9_nmse,S(5,:));
%     hold on;
    plot(x_table,y_amp_net_9_m_nmse,S(6,:));
    hold off;
%     legend('STOMP','SWOMP','DUAMP-Net','DUAMP-Net-M');
    legend('STOMP','SWOMP','DUAMPNet-M');
    xlabel('CR:M/N');
    ylabel('Time(s)');
    title('5psi(N=4096)(phi:Gaussian)(psi:dwt)');

