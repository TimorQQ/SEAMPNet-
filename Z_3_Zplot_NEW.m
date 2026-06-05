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

x_table=[0.01,0.1,0.25,0.3,0.4,0.5];

% %-----50PSI--------------------------
y_stomp_nmse=[0.5 0.5 0.0169	0.0154	0.0126	0.0103];
y_swomp_nmse=[0.5 0.0246	0.0199	0.0123	0.0102	0.0091];
% y_amp_net_9_nmse=[0.2238,0.0816,0.0493,0.0209,0.0166,0.0119,0.0105];
y_amp_net_9_m_nmse=[0.0956	0.0132	0.0036	0.0026	0.0015	0.0012];


figure;
    plot(x_table,y_stomp_nmse,S(1,:));
    hold on;
    plot(x_table,y_swomp_nmse,S(4,:));
    hold on;
%     plot(x_table,y_amp_net_9_nmse,S(5,:));
%     hold on;
    plot(x_table,y_amp_net_9_m_nmse,S(6,:));
    hold off;


    legend('STOMP','SWOMP','AEAMPNet+');
    xlabel('CR:M/N');
    ylabel('NMSE');
%     title('50psi(N=4096)(phi:Gaussian)(psi:dwt)');
    title('50psi');

%局部放大图中的信息
    axes('position',[0.5,0.3,0.37,0.4]);
    plot(x_table(3:6),y_stomp_nmse(3:6),S(1,:));
    hold on;
    plot(x_table(3:6),y_swomp_nmse(3:6),S(4,:));
    hold on;
%     plot(x_table(3:7),y_amp_net_9_nmse(3:7),S(5,:));
%     hold on;
    plot(x_table(3:6),y_amp_net_9_m_nmse(3:6),S(6,:));
    hold off;

    axis([0.2,0.52,0,0.03]);

%% 第3章 50psi重构时间对比图
clc;
clear;
close all;

S = ['-ks';'-ko';'-yd';'-gv';'-b*';'-r.';'-rx';'-r+'];
x_table=[0.01,0.1,0.25,0.3,0.4,0.5];
% %-----50PSI--------------------------
y_stomp_nmse=[0.0321 0.0321 0.0321	0.0345	0.0348	0.0526];
y_swomp_nmse=[0.0256 0.0256	0.0489	0.0581	0.0629	0.0732];
% y_amp_net_9_nmse=[0.2421	0.0176	0.0179	0.0180	0.0176	0.0172	0.0175];
y_amp_net_9_m_nmse=[0.0171	0.0152	0.0155	0.0162	0.0151	0.0161];

figure;
    plot(x_table,y_stomp_nmse,S(1,:));
    hold on;
    plot(x_table,y_swomp_nmse,S(4,:));
    hold on;
%     plot(x_table,y_amp_net_9_nmse,S(5,:));
%     hold on;
    plot(x_table,y_amp_net_9_m_nmse,S(6,:));
    hold off;

%    
    legend('STOMP','SWOMP','SEAMPNet+');
    xlabel('CR:M/N');
    ylabel('Time(s)');
%     title('50psi(N=4096)(phi:Gaussian)(psi:dwt)');
title('50psi');




%% 第3章 15psi重构误差对比图  
clc;
clear;
close all;

S = ['-ks';'-ko';'-yd';'-gv';'-b*';'-r.';'-rx';'-r+'];
% S = ['-rs';'-kp';'-b*';'-mv';'-gd';'-kx';'-k+';'-ko'];
x_table=[0.01,0.1,0.25,0.3,0.4,0.5];
y_stomp_nmse=[1	0.4249	0.0894	0.0687	0.0521	0.0369 ];
y_swomp_nmse=[1	0.1383	0.0862	0.0448	0.0393	0.0303];
y_amp_net_9_nmse=[0.2696	0.1706	0.1121	0.0643	0.0481	0.0383	0.0237];
y_amp_net_9_m_nmse=[0.1851	0.0498	0.0121	0.0091	0.0048	0.0021 ];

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
    legend('STOMP','SWOMP','SEAMPNet+');
    xlabel('CR:M/N');
    ylabel('NMSE');
%     title('15psi(N=4096)(phi:Gaussian)(psi:dwt)');
title('15psi');

    % 局部放大图中的信息
    axes('position',[0.5,0.3,0.37,0.4]);
    plot(x_table(3:6),y_stomp_nmse(3:6),S(1,:));
    hold on;
    plot(x_table(3:6),y_swomp_nmse(3:6),S(4,:));
    hold on;
%     plot(x_table(3:7),y_amp_net_9_nmse(3:7),S(5,:));
%     hold on;
    plot(x_table(3:6),y_amp_net_9_m_nmse(3:6),S(6,:));
    hold off;

    axis([0.2,0.52,0,0.12]);

%% 第3章 15psi重构时间对比图
clc;
clear;
close all;

S = ['-ks';'-ko';'-yd';'-gv';'-b*';'-r.';'-rx';'-r+'];
x_table=[0.01,0.1,0.25,0.3,0.4,0.5];
% %-----15PSI--------------------------
y_stomp_nmse=[0.0161 0.0161	0.0302	0.0306	0.0356	0.0542];
y_swomp_nmse=[0.0232 0.0232	0.0448	0.0581	0.0685	0.0661
];
y_amp_net_9_nmse=[0.2421	0.0176	0.0173	0.0170	0.0172	0.0170	0.0172];
y_amp_net_9_m_nmse=[0.0146	0.0148	0.0151	0.0155	0.0151	0.0159];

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
    legend('STOMP','SWOMP','SEAMPNet+');
    xlabel('CR:M/N');
    ylabel('Time(s)');
%     title('15psi(N=4096)(phi:Gaussian)(psi:dwt)');
title('15psi');

axis([0,0.5,0.01,0.09]);


%% 第3章 5psi重构误差对比图
clc;
clear;
close all;

S = ['-ks';'-ko';'-yd';'-gv';'-b*';'-r.';'-rx';'-r+'];
% S = ['-rs';'-kp';'-b*';'-mv';'-gd';'-kx';'-k+';'-ko'];

x_table=[0.01,0.1,0.25,0.3,0.4,0.5];
%-----5PSI--------------------------
y_stomp_nmse=[1 0.7548	0.3899	0.2352	0.0947	0.0546];
y_swomp_nmse=[1	0.5975	0.2052	0.0963	0.0529	0.0394];
y_amp_net_9_nmse=[0.5335	0.2485	0.1074	0.024	0.0120	0.0046	0.0026];
y_amp_net_9_m_nmse=[0.4306	0.0757	0.0026	0.0017	0.0008	0.0004];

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
    legend('STOMP','SWOMP','SEAMPNet+');
    xlabel('CR:M/N');
    ylabel('NMSE');
    title('5psi');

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
x_table=[0.01,0.1,0.25,0.3,0.4,0.5];
%-----5PSI--------------------------
y_stomp_nmse=[0.0178  0.0161	0.0215	0.0301	0.0442	0.0711];
y_swomp_nmse=[0.0178 0.0178	0.0568	0.0648	0.0659	0.0722];
% y_amp_net_9_nmse=[0.2445	0.0176	0.0173	0.0170	0.0172	0.0170	0.0172];
y_amp_net_9_m_nmse=[0.0151	0.0151	0.0146	0.0149	0.0147	0.0152];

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
legend('STOMP','SWOMP','SEAMPNet+');
    xlabel('CR:M/N');
    ylabel('Time(s)');
    title('5psi');

axis([0,0.5,0,0.09]);
