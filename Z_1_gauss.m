%% 验证高斯矩阵
clear all;
close all;
clc;

% 对比AMPNet采样矩阵
load('D:\DDD\20230913-matlab_code\sampling_matrix\25.mat')
data=sampling_matrix;
% 绘制直方图
figure;
histogram(data, 'Normalization', 'pdf'); % 将直方图归一化为概率密度函数




% 设置随机种子，保证结果可复现
% rng(2); % 或者 rng('default');
% 定义矩阵大小
m = 272; n = 1089;
% 生成高斯矩阵
gaussian_matrix = randn(m, n)/sqrt(n);
% 进行正交化处理
orthogonal_matrix = gramschmidt(gaussian_matrix');
% 导入数据
data = orthogonal_matrix'; % 替换为您的矩阵数据
% 计算统计指标
% mu = mean(data);
% sigma = std(data);
% 绘制直方图
figure;
histogram(data, 'Normalization', 'pdf'); % 将直方图归一化为概率密度函数




% %保存矩阵  
% % 指定文件名
% filename = '1.mat';
% sampling_matrix = data;
% % 保存矩阵到.mat文件
% save(filename, 'sampling_matrix');



