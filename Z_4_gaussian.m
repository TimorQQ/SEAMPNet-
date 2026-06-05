%% 
clear all;
close all;
clc;


%% 
clear all;
close all;
clc;

% 设置随机种子，保证结果可复现
rng(1); % 或者 rng('default');
 
% 定义矩阵大小
m = 3; n = 3;
 
% 生成高斯矩阵
gaussian_matrix = randn(m, n);
disp(gaussian_matrix);

% 导入数据
data = gaussian_matrix; % 替换为您的矩阵数据

% 计算统计指标
mu = mean(data);
sigma = std(data);

% 绘制直方图
histogram(data, 'Normalization', 'pdf'); % 将直方图归一化为概率密度函数

% 拟合正态分布曲线
x = linspace(min(data), max(data), 100); % 生成一系列用于绘制曲线的x值
y = normpdf(x, mu, sigma); % 根据均值和标准差生成正态分布曲线上的y值
hold on;
plot(x, y, 'r', 'LineWidth', 2); % 绘制正态分布曲线（红色）

% 添加图例和标签
legend('数据分布', '正态分布');
xlabel('数据值');
ylabel('概率密度');

% 判断是否符合高斯分布
ks_test = kstest(data); % 使用Kolmogorov-Smirnov检验判断数据是否符合正态分布
if ks_test == 0
    disp('数据符合高斯分布');
else
    disp('数据不符合高斯分布');
end


%%  检验是否符合正态分布
clear all;
close all;
clc;
%生成一组随机数据
x = randn(100,5);
%绘制正态概率图
normplot(x)
% 进行Kolmogorov-Smirnov检验
[h,p] = kstest(x)
if h == 0
disp('数据符合正态分布' )
else
disp('数据不符合正态分布' )
end
%%

clear all;
close all;
clc;


% 设置矩阵的大小
rows = 5; % 矩阵的行数
cols = 3; % 矩阵的列数

% 生成高斯矩阵
matrix = randn(rows, cols);

% 进行正交化处理
orthogonal_matrix = gramschmidt(matrix);

% 打印原始矩阵和正交化后的矩阵
disp('原始矩阵：');
disp(matrix);
disp('正交化后的矩阵：');
disp(orthogonal_matrix);

%%

clear all;
close all;
clc;

%一维高斯分布
x=-6:0.1:6;
y1=normpdf(x,0,0.5);
y2=normpdf(x,0,1);
y3=normpdf(x,0,1.5)
y4=normpdf(x,-2,1)
plot(x,y1,'r-',x,y2,'g-',x,y3,'b-',x,y4,'y-');  % '-'表示实线
title('一维高斯分布')
legend('mu=0,sigma=0.5','mu=0,sigma=1'...  %换行...
    ,'mu=0,sigma=1.5','mu=0,sigma=1')




