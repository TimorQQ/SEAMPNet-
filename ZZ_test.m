%%
clear all;close all;clc;      
M = 64;%观测值个数      
N = 256;%信号x的长度      
K = 10;%信号x的稀疏度      
Index_K = randperm(N);      
x = zeros(N,1);      
x(Index_K(1:K)) = 5*randn(K,1);%x为K稀疏的，且位置是随机的      
Psi = eye(N);%x本身是稀疏的，定义稀疏矩阵为单位阵x=Psi*theta      
Phi = randn(M,N);%测量矩阵为高斯矩阵  
Phi = orth(Phi')';    
A = Phi * Psi;%传感矩阵    
% sigma = 0.005;    
% e = sigma*randn(M,1);  
% y = Phi * x + e;%得到观测向量y      
y = Phi * x;%得到观测向量y    
% 恢复重构信号x      
tic      
theta = IHT_Basic(y,A,K); 
% theta = cs_iht(y,A,size(A,2));
% theta = hard_l0_Mterm(y,A,size(A,2),round(1.5*K),'verbose',true);
x_r = Psi * theta;% x=Psi * theta      
toc      
% 绘图      
figure;      
plot(x_r,'k.-');%绘出x的恢复信号      
hold on;      
plot(x,'r');%绘出原信号x      
hold off;      
legend('Recovery','Original')      
fprintf('\n恢复残差：');      
norm(x_r-x)%恢复残差   
% ————————————————
% 版权声明：本文为CSDN博主「jbb0523」的原创文章，遵循CC 4.0 BY-SA版权协议，转载请附上原文出处链接及本声明。
% 原文链接：https://blog.csdn.net/jbb0523/article/details/52079687


%%
clear all;
close all;
clc;

for cnt=1:9
    cnt
end













%%
clear all;
close all;
clc;




% 原信号50psi
pathname = 'D:\DDD\20230913-matlab_code\shock_data\50psi\';
filename = '20170106_100507(设备1)(通道4).mat';

load([pathname,filename],'DataMemory');
DataMemory4096 = DataMemory(1:4096,1);

x=DataMemory4096;
M=2048;%观测值个数
N=4096;%信号x的长度
K=124;%信号x的稀疏度

Psi = dwtmtx(N,'db10',7); %x本身是稀疏的，定义稀疏矩阵为单位阵x=Psi*theta


Phi = randn(M,N)/sqrt(N);%测量矩阵为高斯矩阵
A = Phi * Psi';%传感矩阵
y = Phi * x;%得到观测向量y



        tic
            hat_y=CCoSaMP(y,A,K,N);
             hat_x=real(Psi'*hat_y.');              
        toc
            cgomp_x=hat_x;
%       %误差指标   nmse-归一化均方误差    rmse-均方根误差            
            cgomp_nmse=norm(hat_x-x)/norm(x)
            cgomp_rmse=norm(hat_x-x)

        figure;
            plot(cgomp_x,'r');
        hold on
        plot(DataMemory4096,'b'); 
            legend('CGOMP','Orign');
        title(fullfile(filename));


%%
clear all;
close all;
clc;
% 原信号50psi
pathname = 'D:\DDD\20230913-matlab_code\shock_data\50psi\';
filename = '20170106_100507(设备1)(通道4).mat';

load([pathname,filename],'DataMemory');
DataMemory4096 = DataMemory(1:4096,1);

x=DataMemory4096;
M=2048;%观测值个数
N=4096;%信号x的长度
K=145;%信号x的稀疏度

Psi = dwtmtx(N,'db10',7); %x本身是稀疏的，定义稀疏矩阵为单位阵x=Psi*theta


Phi = randn(M,N)/sqrt(N);%测量矩阵为高斯矩阵
A = Phi * Psi';%传感矩阵
y = Phi * x;%得到观测向量y
% 恢复重构信号x
tic
[theta,KK,pos_r,le,pos_Ck] = CS_VSRESAMP3(y,A,0.035);
       x_r = Psi' * theta;% x=Psi * theta
%        t2 = clock;
% theta = CS_SAMP( y,A,1);
% x_r = Psi * theta;% x=Psi * theta
toc
% 绘图
figure;
plot(x_r,'k.-');%绘出x的恢复信号
hold on;
plot(x,'r');%绘出原信号x
hold off;
legend('Recovery','Original')
fprintf('\n恢复残差：');
norm(x_r-x)%恢复残差

% M=2048;
% N=4096;
% 
%  Psi = dwtmtx(N,'db10',7); 
% Phi = randn(M,N)/sqrt(M);%测量矩阵为高斯矩阵  
% A = Phi * Psi';%传感矩阵  
% y = Phi * x;%得到观测向量y 
% K=0.035;
% %tic和toc用来记录MATLAB命令执行的时间 
% tic %开始计时 
% [theta,KK,pos_r,le,pos_Ck] = CS_VSRESAMP3(y,A,0.035);
% x_r = Psi'* theta;% x=Psi * theta  
% toc %计时结束
% 
% figure(6);  
% plot(x_r,'b');%绘出x的恢复信号  
% hold on;  
% plot(x,'r');%绘出原信号x  
% hold off;  
% legend('Recovery','Original')  
% fprintf('\n恢复残差：');  
% norm(x_r-x)%恢复残差 
% %----先验条件-----------------------
% M = 2048;%观测值个数
% N = 4096;%信号x的长度
% K = 600;%信号x的稀疏度
% 
% %稀疏矩阵 x本身是稀疏的，定义稀疏矩阵为单位阵x=Psi*theta
% %  Psi=dwtmtx( N,'sym9',8);
% %  Psi=fft(eye(N,N))/sqrt(N);
% %  Psi=dwtmtx( N,'sym9',5);
%  Psi = dwtmtx(N,'db10',7); 
% % Psi=dctmtx(N);
% %测量矩阵为高斯矩阵
% Phi = randn(M,N)/sqrt(N);
% %传感矩阵 恢复矩阵(测量矩阵*正交反变换矩阵) 
% A = Phi * Psi';
% %得到观测向量y
% y = Phi * x;
% % 恢复重构信号x
% 
% 
% 
% % 恢复重构信号x
% tic
% theta = CS_ROMP(y,A,K);
% x_r = Psi' * theta;% x=Psi * theta
% toc
% % 绘图
% figure;
% plot(x_r,'k.-');%绘出x的恢复信号
% hold on;
% plot(x,'r');%绘出原信号x
% hold off;
% legend('Recovery','Original')
% fprintf('\n恢复残差：');
% norm(x_r-x)%恢复残差



% %----先验条件-----------------------
% M = 1024;%观测值个数
% N = 4096;%信号x的长度
% K = 600;%信号x的稀疏度
% 
% %稀疏矩阵 x本身是稀疏的，定义稀疏矩阵为单位阵x=Psi*theta
% %  Psi=dwtmtx( N,'sym9',8);
% %  Psi=fft(eye(N,N))/sqrt(N);
% %  Psi=dwtmtx( N,'sym9',5);
%  Psi = dwtmtx(N,'db10',7); 
% % Psi=dctmtx(N);
% %测量矩阵为高斯矩阵
% Phi = randn(M,N)/sqrt(N);
% %传感矩阵 恢复矩阵(测量矩阵*正交反变换矩阵) 
% A = Phi * Psi';
% %得到观测向量y
% y = Phi * x;
% % 恢复重构信号x
% 
%     tic
%         theta = CS_CoSaMP(y,A,K);
%         x_r = Psi' * theta;% x=Psi * theta      
%     toc
%         omp_x=x_r;
% 
% % 绘图
% figure;
%    plot(omp_x,'k.-');%绘出x的恢复信号
%    hold on;
%    plot(x,'r');%绘出原信号x
%    hold off;
%    legend('OMP','Original')
%    title("50psi");
% %误差指标   nmse-归一化均方误差    rmse-均方根误差            
% omp_nmse=norm(omp_x-x.')/norm(x)
% omp_rmse=norm(omp_x-x.')
% 
% 








%% 20230911测试实验

% 读数据

pathname = 'D:\DDD\20230913-matlab_code\shock_data\50psi\';
filename = '20170106_100507(设备1)(通道4).mat';
load([pathname,filename],'DataMemory');
% DataMemory=DataMemory(1:1089);


%------------先验条件---------------------
        N = 4096;%信号x的长度
%         M=1024;    %观测值
        M=2048;    %观测值
        K = 600;%稀疏度
%       %稀疏矩阵
%         Psi=dwtmtx( N,'sym9',8);
%       Psi=fft(eye(N,N))/sqrt(N);
%       Psi=dwtmtx( N,'sym9',5);
      Psi=dctmtx(N);
%       %观测矩阵
        Phi=randn(M,N); 

%       %恢复矩阵(测量矩阵*正交反变换矩阵)  
        T=Phi*Psi';  
%-----------------------------------------
% for i=1:l-2
% % for i=1:l-2-1
%     i
%         filename=Filesname(i+2).name;
%         load([path,filename])
        DataMemory4096 = DataMemory(1:4096,1);
       

        p = DataMemory4096;
        x=p';

        N = 4096;%信号x的长度
%         M=1024;    %观测值
        M=2048;    %观测值
        K = 600;%稀疏度
%       %稀疏矩阵
%         Psi=dwtmtx( N,'sym9',8);
      Psi=fft(eye(N,N))/sqrt(N);
%       Psi=dwtmtx( N,'sym9',5);
%       Psi=dctmtx(N);
%       %观测矩阵
        Phi=randn(M,N); 
%       %恢复矩阵(测量矩阵*正交反变换矩阵)  
        T=Phi*Psi';                                       
%       %采样值
        y=Phi*x';

% %--------OMP---------------------------------------------        
        tic
            hat_y=OMP(y,T,K,N,M);
            hat_x=real(Psi'*hat_y.');           
        toc
            omp_x=hat_x;
%       %误差指标   nmse-归一化均方误差    rmse-均方根误差            
            omp_nmse=norm(hat_x-x.')/norm(x)
            omp_rmse=norm(hat_x-x.')

        figure;
             plot(omp_x,'r');
        hold on
        plot(DataMemory4096,'b'); 
            legend('OMP','Orign');
        title(fullfile(filename));


% end





%%  Z_3_Zplot老代码 备份


%% 清除运行历史
clc;
clear;
close all;

%% 第一个对比图
clc;
clear;
close all;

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

    legend('STOMP','SWOMP','DUAMP-Net','DUAMP-Net-M');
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
    axis([0.2,0.52,0,0.05]);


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
%% 清除运行历史
clc;
clear;
close all;



A = [1 2; 3 4; 5 6] % 示例矩阵
Q = gramschmidt(A)% 正交处理矩阵A的每一行

