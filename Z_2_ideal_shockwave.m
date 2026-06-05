%%  
% 本文件是绘制论文第二章图
clc;
clear;
close all;
%% 理想冲击波绘制 
clc;
clear;
close all;
% %20221116V1.1-kk
t1=0.01;%冲击波信号到达时间
t11=0:0.00001:t1;
t12=t1:0.00001:0.04;
t2=t1+0.00335;%t2-t1为正压力作用时间
c=4;             %衰减系数 越小负压区越大 反之 标值4 依据冲击波传播介质选择，通常为1
P=0.0325;        %冲击波信号超压峰值

p1=zeros(1,length(t11));
p2=     P* ( (1-t12/t2).*exp(1).^(-(c*t12)/t2) )/( (1-t1/t2).*exp(1).^(-(c*t1)/t2) );
% p2=     P* ( (1-t12/t2).*exp(1).^(-(c*t12)/t2) );
t=[t11 t12];
p=[p1 p2];
plot(t,p);
xlabel('时间（s）');
ylabel('压力（MPa）');
% title('理想冲击波信号时域波形');

%%  理想冲击波绘制 2.0-kk
clc;
clear;
close all;

Fs=2e6;
t1=0.01;%冲击波信号到达时间
t2=t1+0.00335;%t2-t1为正压力作用时间 也是冲击波结束时间
t3=0.04;
P=0.0325;        %冲击波信号超压峰值
c=4;             %衰减系数 越小负压区越大 反之 标值4 依据冲击波传播介质选择，通常为1
t11=linspace(0,t1,Fs*t1);
t12=linspace(t1,t3,Fs*(t3-t1));
p1=zeros(1,length(t11));
p2=     P* ( (1-t12/t2).*exp(1).^(-(c*t12)/t2) )/( (1-t1/t2).*exp(1).^(-(c*t1)/t2) );
t=[t11 t12];
p=[p1 p2];
figure;
plot(t,p);
xlabel('时间（s）');
ylabel('压力（MPa）');
% axis([0, 0.04,-0.005,0.035]);

%% 对理想冲击波信号进行离散傅里叶变换V2.0
clc;
clear;
close all;

Fs=2e6;
t1=0.01;%冲击波信号到达时间
t2=t1+0.00335;%t2-t1为正压力作用时间 
t3=0.04;  %冲击波结束时间
P=0.0325;        %冲击波信号超压峰值
c=4;             %衰减系数 越小负压区越大 反之 标值4 依据冲击波传播介质选择，通常为1
t11=linspace(0,t1,Fs*t1);
t12=linspace(t1,t3,Fs*(t3-t1));
p1=zeros(1,length(t11));
p2=     P* ( (1-t12/t2).*exp(1).^(-(c*t12)/t2) )/( (1-t1/t2).*exp(1).^(-(c*t1)/t2) );
t=[t11 t12];
p=[p1 p2];

N=length(p);    %  信号长度
% Ts=1:N;   %  采样序列
% Ts2=1:N/2+1;

Ts=0:(1/Fs):((N-1)/Fs);   %  采样序列
Ts2=1:N/2+1;
%理想冲击波信号傅里叶变换
y_fft=fft(p,N);
figure
plot(Ts,y_fft);
title('FFT');
%理想冲击波信号傅里叶变换后取绝对值
figure
plot(Ts,abs(y_fft));
title('FFTabs(y_fft)');
%理想冲击波信号傅里叶变换后取绝对值后取一半
y_fft=abs(y_fft);
y_fft2=y_fft(1,Ts2);
figure
x_fft_fs=Fs/N;
X_fft=linspace(0,x_fft_fs*(N/2+1),(N/2+1));
% X_fft=0:x_fft_fs*N/2;
plot(X_fft,abs(y_fft2));
title('FFTabs(y_fft/2)')

% axis([0,400000,0,100]);

% %理想冲击波信号稀疏度分析
% 将数组从大到小排列sort(A,'descend')
y_fft3=sort(y_fft,'descend');
figure
plot(Ts,y_fft3);
title('稀疏度');


%% 对理想冲击波信号进行离散傅里叶变换v1.0
clc;
clear;
close all;

t1=0.01;%冲击波信号到达时间

t11=0:0.00001:t1;
t12=t1:0.00001:0.04;
t2=t1+0.00335;%t2-t1为正压力作用时间
c=4;             %衰减系数 越小负压区越大 反之 标值4 依据冲击波传播介质选择，通常为1
P=0.0325;        %冲击波信号超压峰值

p1=zeros(1,length(t11));
p2=     P* ( (1-t12/t2).*exp(1).^(-(c*t12)/t2) )/( (1-t1/t2).*exp(1).^(-(c*t1)/t2) );
t=[t11 t12];
p=[p1 p2];

N=length(p);    %  信号长度
% Ts=1:N;   %  采样序列
% Ts2=1:N/2+1;
Ts=0:N;   %  采样序列
Ts2=1:N/2+1;
%理想冲击波信号傅里叶变换
y_fft=fft(p,N);
figure
plot(Ts,y_fft);
title('FFT');
%理想冲击波信号傅里叶变换后取绝对值
figure
plot(Ts,abs(y_fft));
title('FFTabs(y_fft)');
%理想冲击波信号傅里叶变换后取绝对值后取一半
y_fft=abs(y_fft);
y_fft2=y_fft(1,Ts2);
figure
plot(Ts2,abs(y_fft2));
title('FFTabs(y_fft/2)')




% %理想冲击波信号稀疏度分析
% % 将数组从大到小排列sort(A,'descend')
% y_fft3=sort(y_fft,'descend');
% figure
% plot(Ts,y_fft3);
% title('稀疏度');






