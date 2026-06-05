%%
%加载.mat文件 并画出

% N=4002;    %  信号长度
% Ts=1:N;   %  采样序列
% Ts2=1:N/2+1;
% %理想冲击波信号
% load('ideal_shockwave.mat');
% figure
% plot(Ts,p);
% title('理想冲击波信号')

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
% y_fft2=y_fft(1,Ts2);
% figure
% plot(Ts2,abs(y_fft2));
% title('FFTabs(y_fft/2)')
% 
% %理想冲击波信号稀疏度分析
% % 将数组从大到小排列sort(A,'descend')
% y_fft3=sort(y_fft,'descend');
% figure
% plot(Ts,y_fft3);
% title('稀疏度');



%%  理想冲击波信号-离散傅里叶变换（DFT）
% y_dft=fft(p,N)/sqrt(N);
% 
% y_dft=abs(y_dft);
% 
% 
% figure
% plot(Ts,y_dft);
% title('DFT');


%%  理想冲击波信号-离散余弦变换变换（DCT）
%error 不能输出double类型
% y_dct=dctmtx(p);
% 
% y_dct=abs(y_dct);
% 
% 
% figure
% plot(Ts,y_dct);
% title('DCT');


%%
% %20221115V1.0-kk
% %理想冲击波绘制   并保存为.mat文件
% % t=linspace(-500,10000);
% A=0.01;          %正压值结束时间
% B=0.01335;
% c=4;             %衰减系数
% P=0.0325;        %冲击波信号超压峰值
% t1=0:0.00001:A;
% p1=zeros(1,length(t1));
% t2=A:0.00001:0.04;
% 
% p2=     0.033* ( (1-t2/B).*exp(1).^(-(c*t2)/B) )/( (1-A/B).*exp(1).^(-(c*A)/B) );
% t=[t1 t2];
% p=[p1 p2];
% % subplot(3,1,1);
% 
% plot(t,p);
% xlabel('时间（s）');
% ylabel('压力（MPa）');
% title('理想冲击波信号时域波形');
% % save ideal_shockwave.mat p;  %保存p为,mat文件
% % axis([0 0.04 -0.005 0.035]);

% %20221116V1.1-kk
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
plot(t,p);
xlabel('时间（s）');
ylabel('压力（MPa）');
% title('理想冲击波信号时域波形');