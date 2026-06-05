%% 清除运行历史
clc;
clear;
close all;

%% 第4章 50psi 不同算法NMSE对比图
clc;
clear;
close all;

S = ['-ks';'-ko';'-yd';'-gv';'-b*';'-r.';'-rx';'-r+'];
x_table=[0.1,0.2,0.3,0.4,0.5];

% % %-----50PSI--------------------------
% 
% y_CGOMP_nmse  =[ 0.0299 0.0166 0.0156 0.0150	0.0145];
% y_COMP_nmse   =[0.0247 0.0139 0.0128 0.0125	0.0118];
% y_CoSaMP_nmse =[0.0362 0.0132 0.0134 0.0119	0.0115];
% y_GOMP_nmse   =[0.0362 0.0170 0.0146 0.0110	0.0083];
% y_SP_nmse     =[0.0334 0.0144 0.0128 0.0117	0.0116];
% y_SSDCS_nmse=[0.0226	0.0126	0.0104	0.0089	0.0074];

% % %-----15PSI--------------------------
% 
% y_CGOMP_nmse  =[ 0.1486	0.0777	0.0738	0.0703	0.0691];
% y_COMP_nmse   =[0.1072	0.0740	0.0715	0.0714	0.0709];
% y_CoSaMP_nmse =[0.2241	0.0604	0.0541	0.0512	0.0497];
% y_GOMP_nmse   =[0.1884	0.0759	0.0597	0.0361	0.0281];
% y_SP_nmse     =[0.2046	0.0601	0.0538	0.0517	0.0511];
% y_SSDCS_nmse=[0.1052	0.0601	0.0463	0.0345	0.0278];

% %-----5PSI--------------------------

y_CGOMP_nmse  =[0.6495	0.5950	0.5940	0.5934	0.5931];
y_COMP_nmse   =[0.4615	0.4682	0.4674	0.4682	0.4648];
y_CoSaMP_nmse =[0.1871	0.1688	0.1726	0.1705	0.1695];
y_GOMP_nmse   =[0.4095	0.1415	0.0946	0.0482	0.0116];
y_SP_nmse     =[0.4060	0.1767	0.1752	0.1714	0.1696];
y_SSDCS_nmse=[0.0622	0.0431	0.0144	0.0143	0.0142];


figure;

    plot(x_table,y_CGOMP_nmse,S(8,:));

    hold on;
    plot(x_table,y_COMP_nmse,S(2,:));
    plot(x_table,y_CoSaMP_nmse,S(4,:));
    plot(x_table,y_GOMP_nmse,S(6,:));
    plot(x_table,y_SP_nmse,S(5,:));
    plot(x_table,y_SSDCS_nmse,S(1,:));
    hold off;

%     legend('CCoSaMP','CGOMP','COMP','CoSaMP','GOMP','OMP','ROMP','SP','STOMP','SWOMP','DUAMP-Net','DUAMP-Net-M');
   legend('CGOMP','COMP','CoSaMP','GOMP','SP','SSDCSNet');
    xlabel('CR:M/N');
    ylabel('NMSE');
    title('5psi');

axis([0.1,0.5,0,1]);

%% 第3章 50psi 不同重构算法重构时间对比图
clc;
clear;
close all;

S = ['-ks';'-ko';'-yd';'-gv';'-b*';'-r.';'-rx';'-r+'];
x_table=[0.1,0.2,0.3,0.4,0.5];

% % %-----50PSI--------------------------
% 
% y_CGOMP_time  =[ 0.3109	0.6649	0.8455	2.1911	3.2000];
% y_COMP_time   =[0.0444	0.1458	0.1222	0.1818	0.2300];
% y_CoSaMP_time =[0.5627	0.8470	0.8954	1.1614	1.3643];
% y_GOMP_time   =[0.3331	0.5580	0.7129	1.5715	3.4076];
% y_SP_time     =[0.3182	0.5150	0.6265	0.7457	0.8386];
% y_SSDCS_time  =[0.0153	0.0153	0.0157	0.0152	0.0149];

% % %-----15PSI--------------------------
% 
% y_CGOMP_time  =[0.3145	0.5135	0.7225	1.4106	2.6544];
% y_COMP_time   =[0.0453	0.0896	0.1229	0.1569	0.1953];
% y_CoSaMP_time =[0.4685	0.7929	0.8437	0.9993	1.2977];
% y_GOMP_time   =[0.3006	0.5198	0.7250	1.9557	2.7969];
% y_SP_time     =[0.2828	0.4157	0.4812	0.5751	0.6953];
% y_SSDCS_time  =[0.0145	0.0170	0.0167	0.0182	0.0168];


% %-----5PSI--------------------------

y_CGOMP_time  =[0.3500	0.5395	0.7275	1.5416	5.008];
y_COMP_time   =[0.1171	0.1349	0.1854	0.2675	0.1944];
y_CoSaMP_time =[0.8970	1.3774	1.2415	1.4552	2.0398];
y_GOMP_time   =[0.7144	0.7636	1.1115	1.9117	3.6951];
y_SP_time     =[0.2736	0.6222	1.0587	1.1206	1.3343];
y_SSDCS_time  =[0.0160	0.0174	0.0141	0.0140	0.0151];

figure;
    plot(x_table,y_CGOMP_time,S(8,:));

    hold on;
    plot(x_table,y_COMP_time,S(2,:));
    plot(x_table,y_CoSaMP_time,S(4,:));
    plot(x_table,y_GOMP_time,S(6,:));
    plot(x_table,y_SP_time,S(5,:));
    plot(x_table,y_SSDCS_time,S(1,:));
    hold off;

%     legend('CCoSaMP','CGOMP','COMP','CoSaMP','GOMP','OMP','ROMP','SP','STOMP','SWOMP','DUAMP-Net','DUAMP-Net-M');
   legend('CGOMP','COMP','CoSaMP','GOMP','SP','SSDCSNet');
    xlabel('CR:M/N');
    ylabel('Time(s)');
    title('5psi');

% axis([0,0.52,0,0.08]);

%%  

S = ['-ks';'-ko';'-yd';'-gv';'-b*';'-r.';'-rx';'-r+'];
% S = ['-rs';'-kp';'-b*';'-mv';'-gd';'-kx';'-k+';'-ko'];
% x_table=[0.01 0.04 0.1 0.25 0.3 0.4 0.5];
% y_stomp_nmse=[1 1 0.5132 0.0364 0.0311 0.0235 0.0185];
x_table=[0.01,0.04,0.1,0.25,0.3,0.4,0.5];




% %-----50PSI--------------------------
y_stomp_nmse=[1,1,0.5132,0.0364,0.0311,0.0235,0.0185];
y_swomp_nmse=[1,0.6598,0.0628,0.0242,0.0207,0.0176,0.0146];
y_amp_net_9_nmse=[0.2238,0.0816,0.0493,0.0209,0.0166,0.0119,0.0105];
y_amp_net_9_m_nmse=[0.0859	0.0447	0.0248	0.0071	0.0058	0.0045	0.0029];
% %-----5PSI--------------------------
% y_stomp_nmse=[1	1	0.6732	0.5285	0.4874	0.2525	0.1080];
% y_swomp_nmse=[1	0.7062	0.9461	0.2849	0.2175	0.1258	0.1370];
% y_amp_net_9_nmse=[0.5335	0.2485	0.1074	0.024	0.0120	0.0046	0.0026];
% y_amp_net_9_m_nmse=[0.3556	0.1504	0.0479	0.0032	0.0016	0.0008	0.0004];


figure;
    plot(x_table,y_stomp_nmse,S(1,:));
    hold on;
    plot(x_table,y_swomp_nmse,S(4,:));
    hold on;
    plot(x_table,y_amp_net_9_nmse,S(5,:));
    hold on;
    plot(x_table,y_amp_net_9_m_nmse,S(6,:));
    hold off;

    legend('CCoSaMP','CGOMP','COMP','CoSaMP','GOMP','OMP','ROMP','SP','STOMP','SWOMP','DUAMP-Net','DUAMP-Net-M');
    xlabel('CR:M/N');
    ylabel('NMSE');
    title('50psi(N=4096)(phi:Gaussian)(psi:dwt)');

%     % 局部放大图中的信息
% %-----50PSI--------------------------
    axes('position',[0.5,0.3,0.37,0.4]);


    plot(x_table(3:7),y_stomp_nmse(3:7),S(1,:));
    hold on;
    plot(x_table(3:7),y_swomp_nmse(3:7),S(4,:));
    hold on;
    plot(x_table(3:7),y_amp_net_9_nmse(3:7),S(5,:));
    hold on;
    plot(x_table(3:7),y_amp_net_9_m_nmse(3:7),S(6,:));
    hold off;

%     for ii=1:1:size(KIND,1)
%       plot(M_set,Pre(:,ii+1),S(ii,:));
%       hold on;
%     end
%     hold off
%     axis([0.2,0.52,0,0.05]);


%% 第一个时间对比图
clc;
clear;
close all;

S = ['-ks';'-ko';'-yd';'-gv';'-b*';'-r.';'-rx';'-r+'];
% S = ['-rs';'-kp';'-b*';'-mv';'-gd';'-kx';'-k+';'-ko'];
% x_table=[0.01 0.04 0.1 0.25 0.3 0.4 0.5];
% y_stomp_nmse=[1 1 0.5132 0.0364 0.0311 0.0235 0.0185];
x_table=[0.01,0.04,0.1,0.25,0.3,0.4,0.5];
% %-----50PSI--------------------------
y_stomp_nmse=[0.006	0.007	0.0280	0.0480	0.05	0.064	0.0910];
y_swomp_nmse=[0.007	0.007	0.0250	0.0610	0.061	0.082	0.0980];
y_amp_net_9_nmse=[0.2421	0.0176	0.0179	0.0180	0.0176	0.0172	0.0175];
y_amp_net_9_m_nmse=[0.2378	0.0172	0.0172	0.0171	0.0173	0.0170	0.0174];
% %-----15PSI--------------------------
% y_stomp_nmse=[0.013	0.007	0.012	0.0180	0.022	0.048	0.0930];
% y_swomp_nmse=[0.007	0.007	0.020	0.0610	0.103	0.090	0.0820];
% y_amp_net_9_nmse=[0.2421	0.0176	0.0173	0.0170	0.0172	0.0170	0.0172];
% y_amp_net_9_m_nmse=[0.3061	0.0213	0.0249	0.0240	0.0247	0.0193	0.0264];

%-----5PSI--------------------------
% y_stomp_nmse=[0.008	0.015	0.028	0.0350	0.038	0.2269	0.2330];
% y_swomp_nmse=[0.008	0.014	0.021	0.1790	0.1890	0.1940	0.2280];
% y_amp_net_9_nmse=[0.2445	0.0176	0.0173	0.0170	0.0172	0.0170	0.0172];
% y_amp_net_9_m_nmse=[0.3061	0.0213	0.0249	0.0240	0.0247	0.0193	0.0264];

figure;
    plot(x_table,y_stomp_nmse,S(1,:));
    hold on;
    plot(x_table,y_swomp_nmse,S(4,:));
    hold on;
    plot(x_table,y_amp_net_9_nmse,S(5,:));
    hold on;
    plot(x_table,y_amp_net_9_m_nmse,S(6,:));
    hold off;

    legend('STOMP','SWOMP','DUAMP-Net','DUAMP-Net-M');

    xlabel('CR:M/N');
    ylabel('Time(s)');
    title('50psi(N=4096)(phi:Gaussian)(psi:dwt)');
%     title('recovery(N=4096)(phi:Gaussian)(psi:dwt)');

%     % 局部放大图中的信息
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
% %     for ii=1:1:size(KIND,1)
% %       plot(M_set,Pre(:,ii+1),S(ii,:));
% %       hold on;
% %     end
% %     hold off
%     axis([0.2,0.52,0,0.05]);



%% 第一个对比图   15PSI
clc;
clear;
close all;

S = ['-ks';'-ko';'-yd';'-gv';'-b*';'-r.';'-rx';'-r+'];
% S = ['-rs';'-kp';'-b*';'-mv';'-gd';'-kx';'-k+';'-ko'];
% x_table=[0.01 0.04 0.1 0.25 0.3 0.4 0.5];
% y_stomp_nmse=[1 1 0.5132 0.0364 0.0311 0.0235 0.0185];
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
    plot(x_table,y_amp_net_9_nmse,S(5,:));
    hold on;
    plot(x_table,y_amp_net_9_m_nmse,S(6,:));
    hold off;

    legend('STOMP','SWOMP','DUAMP-Net','DUAMP-Net-M');

    xlabel('CR:M/N');
    ylabel('NMSE');
    title('15psi(N=4096)(phi:Gaussian)(psi:dwt)');

    % 局部放大图中的信息
    axes('position',[0.5,0.3,0.37,0.4]);
    plot(x_table(3:7),y_stomp_nmse(3:7),S(1,:));
    hold on;
    plot(x_table(3:7),y_swomp_nmse(3:7),S(4,:));
    hold on;
    plot(x_table(3:7),y_amp_net_9_nmse(3:7),S(5,:));
    hold on;
    plot(x_table(3:7),y_amp_net_9_m_nmse(3:7),S(6,:));
    hold off;

%     for ii=1:1:size(KIND,1)
%       plot(M_set,Pre(:,ii+1),S(ii,:));
%       hold on;
%     end
%     hold off
    axis([0.2,0.52,0,0.2]);

%%  第二个对比图
  % 清除运行历史
clc;
clear;
close all;

% 读数据
    S = ['-rs';'-kp';'-b*';'-gv';'-yd';'-kx';'-k+';'-ko'];

    pathname = '';
    filename = '20190507_091628(设备1)(通道0).mat';
    load([pathname,filename],'DataMemory');
    N=4096;  
    x=DataMemory(1:N);
    %-----------AMP-Net-9-k-M------------------------------------------
    pathname = '/shocktest_results/20190507__50psi_all/shock_AMP_Net_K_M/50/9/';
    filename = '20190507_091628(设备1)(通道0).mat';
    load([pathname,filename],'name');
    name=(double(name))';
    x_r=name(1:N);

    figure
    subplot(3,1,1)
    plot(x);
    xlabel("信号点");
    ylabel("幅值");
    subplot(3,1,2)
    plot(x_r)
    xlabel("信号点");
    ylabel("幅值");
    subplot(3,1,3)
    plot(x-x_r)
    xlabel("信号点");
    ylabel("绝对误差");


%%  中期冲击波原始信号图
  % 清除运行历史
clc;
clear;
close all;

% 读数据
    S = ['-rs';'-kp';'-b*';'-gv';'-yd';'-kx';'-k+';'-ko'];
    %5psi
%     pathname = 'E:\DDD\20230913-matlab_code\20230910__psi_all\psi5test\';
%     filename = '20170106_132315(设备3)(通道0).mat';
    %15psi
%     pathname = 'E:\DDD\20230913-matlab_code\20230910__psi_all\psi15test\';
%     filename = '20170106_132315(设备2)(通道0).mat';

    %50psi
    pathname = 'D:\DDD\20230913-matlab_code\20230910__psi_all\psi50test\';
    filename = '20170106_100507(设备1)(通道0).mat';


    %50psi
%      pathname = '';
%     filename = '20190507_091628(设备1)(通道0).mat';

%     filename = '20190507_142957(设备1)(通道1).mat';

% filename = '20190507_142957(设备1)(通道6).mat';
    
    load([pathname,filename],'DataMemory');
    N=4096;  
    x=DataMemory(1:16384);

figure
 plot(x);
    xlabel("信号点");
    ylabel("幅值");

%     %-----------AMP-Net-9-k-M------------------------------------------
%     pathname = '/shocktest_results/20190507__50psi_all/shock_AMP_Net_K_M/50/9/';
%     filename = '20190507_091628(设备1)(通道0).mat';
%     load([pathname,filename],'name');
%     name=(double(name))';
%     x_r=name(1:N);
% 
%     figure
%     subplot(3,1,1)
%     plot(x);
%     xlabel("信号点");
%     ylabel("幅值");
%     subplot(3,1,2)
%     plot(x_r)
%     xlabel("信号点");
%     ylabel("幅值");
%     subplot(3,1,3)
%     plot(x-x_r)
%     xlabel("信号点");
%     ylabel("绝对误差");
% 
%     


