
%% 第4章 50psi 不同算法NMSE对比图
clc;
clear;
close all;
S = ['-ks';'-ko';'-yd';'-gv';'-b*';'-r.';'-rx';'-r+'];
x_table=[0.1,0.2,0.3,0.4,0.5];
% % %-----50PSI--------------------------
% 

% y_CoSaMP_nmse =[0.07	0.0218	0.0134	0.0108	0.0102];
% y_GOMP_nmse   =[0.0347	0.0197	0.0144	0.0109	0.0085];
% y_SP_nmse     =[0.0645	0.0191	0.013	0.0111	0.0105];
% y_SSEAMPNet_nmse=[0.0175	0.0161	0.0108	0.0094	0.0084];

% % %-----15PSI--------------------------
% 

% y_CoSaMP_nmse =[0.4	0.1064	0.0482	0.0428	0.0413];
% y_GOMP_nmse   =[0.1732	0.0772	0.0512	0.0375	0.0295];
% y_SP_nmse     =[0.3338	0.0766	0.0472	0.0437	0.0417];
% y_SSEAMPNet_nmse=[0.0861	0.0661	0.0472	0.0355	0.0239];

% %-----5PSI--------------------------

%
y_CoSaMP_nmse =[1.6	1.6	0.1641	0.0542	0.0407];
y_GOMP_nmse   =[0.5931	0.2442	0.105	0.0574	0.0122];
y_SP_nmse     =[1.6	1.541	0.2017	0.0581	0.0411];
y_SSEAMPNet_nmse=[0.0676	0.0474	0.0219	0.0153	0.0121];


figure;



    
    plot(x_table,y_SP_nmse,S(5,:));   
    hold on;
    plot(x_table,y_GOMP_nmse,S(6,:));
    plot(x_table,y_CoSaMP_nmse,S(4,:));
    plot(x_table,y_SSEAMPNet_nmse,S(1,:));
    hold off;

    legend('SP','GOMP','CoSaMP','SSEAMPNet');
    xlabel('CR:M/N');
    ylabel('NMSE');
    title('5psi');

% axis([0.1,0.5,0,0.5]);

%% 第4章 50psi 不同重构算法重构时间对比图
clc;
clear;
close all;

S = ['-ks';'-ko';'-yd';'-gv';'-b*';'-r.';'-rx';'-r+'];
x_table=[0.1,0.2,0.3,0.4,0.5];

% % %-----50PSI--------------------------
% 

% y_CoSaMP_time =[0.4685	1.1618	1.4661	2.1828	2.1204];
% y_GOMP_time   =[0.2824	0.3822	0.6844	1.3306	2.6266];
% y_SP_time     =[0.375	0.6521	0.8581	0.9962	1.1908];
% y_SSEAMPNet_time  =[0.0185	0.0211	0.0208	0.0222	0.0208];

% % %-----5PSI--------------------------
% 

y_CoSaMP_time =[7.5	7.5	10.8264	12.3366	13.0802];
y_GOMP_time   =[0.2818	0.3764	0.6708	1.3588	2.6002];
y_SP_time     =[7.5	7.2181	9.1044	10.6782	12.9352];
y_SSEAMPNet_time  =[0.0193	0.0214	0.0181	0.0181	0.0191];


% %-----15PSI--------------------------


% y_CoSaMP_time =[0.5	1.3798	1.7761	2.2811	2.4526];
% y_GOMP_time   =[0.2822	0.3916	0.6826	1.3552	2.587];
% y_SP_time     =[0.4949	0.7287	0.9464	1.1463	1.3672];
% y_SSDCS_time  =[0.0198	0.0211	0.0208	0.0207	0.0216];

figure;

    plot(x_table,y_SP_time,S(5,:));
    hold on;
    plot(x_table,y_GOMP_time,S(6,:));
    plot(x_table,y_CoSaMP_time,S(4,:));
    plot(x_table,y_SSEAMPNet_time,S(1,:));
    hold off;


   legend('SP','GOMP','CoSaMP','SSEAMPNet');
    xlabel('CR:M/N');
    ylabel('Time(s)');
    title('5psi');

% axis([0,0.52,0,0.08]);