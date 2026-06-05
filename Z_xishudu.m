%% 清除运行历史
clc;
clear;
close all;

%% 读取数据
clc;
clear;
close all;
pathname = 'D:\DDD\20230911-python_code\2022_CAS-nET\20231225_CASNet-main\test_out\';
% filename = 'test_out_CASNet_ratio_0.01_epoch_320_PSNR_0.26_SSIM_0.2635.mat';
% filename = 'test_out_CASNet_ratio_0.04_epoch_320_PSNR_0.30_SSIM_0.3012.mat';
% filename = 'test_out_CASNet_ratio_0.10_epoch_320_PSNR_0.28_SSIM_0.2812.mat';
filename = 'test_out_CASNet_ratio_0.25_epoch_320_PSNR_1.86_SSIM_1.8593.mat';
% filename = 'test_out_CASNet_ratio_0.30_epoch_320_PSNR_1.86_SSIM_1.8566.mat';
% filename = 'test_out_CASNet_ratio_0.40_epoch_320_PSNR_1.86_SSIM_1.8575.mat';
% filename = 'test_out_CASNet_ratio_0.50_epoch_320_PSNR_1.87_SSIM_1.8670.mat';
filename_origin = '20190507_091628(设备1)(通道0).mat';
load([pathname,filename_origin],'DataMemory');
figure
plot(DataMemory);


load([pathname,filename],'name');
DataMemory2 = permute(name,[2,1]);
DataMemory3 = reshape(DataMemory2,[1,16384]);
figure
plot(DataMemory3);
% %   permute(a,[2,1])
% % DataMemory = reshape(DataMemory,[1,16384]);
% figure
% plot(DataMemory);






% figure
% DataMemory=DataMemory(1:4096);
% plot(DataMemory);

%%
%% 清除运行历史
clc;
clear;
close all;

pathname = 'D:\DDD\20230911-python_code\2022_CAS-nET\20231225_CASNet-main\data\';
filename = '2019.mat';
load([pathname,filename],'name');
DataMemory1 = name(5,:,:) ;
DataMemory2 = permute(DataMemory1,[1,3,2]);

DataMemory3 = reshape(DataMemory2,[1,16384]);
figure
plot(DataMemory3);

% a = [([1 ,2,3,4,5,6] )
%     ( [6 ,5,3,2,1,6])]
% b = permute(a,[2,1])
% c = reshape(b,[1,12])
%% 2019-2-0
clc;
clear;
close all;
pathname = 'D:\DDD\20230911-python_code\2022_CAS-nET\20231225_CASNet-main\test_out\2019_2_0\';
% filename = 'test_out_CASNet_ratio_0.01_epoch_320_PSNR_0.44_SSIM_0.4400.mat';
% filename = 'test_out_CASNet_ratio_0.04_epoch_320_PSNR_0.30_SSIM_0.3012.mat';
filename = 'test_out_CASNet_ratio_0.10_epoch_320_PSNR_0.49_SSIM_0.4949.mat';
% filename = 'test_out_CASNet_ratio_0.25_epoch_320_PSNR_1.86_SSIM_1.8593.mat';
% filename = 'test_out_CASNet_ratio_0.30_epoch_320_PSNR_1.86_SSIM_1.8566.mat';
% filename = 'test_out_CASNet_ratio_0.40_epoch_320_PSNR_1.86_SSIM_1.8575.mat';
% filename = 'test_out_CASNet_ratio_0.50_epoch_320_PSNR_1.87_SSIM_1.8670.mat';
filename_origin = '20190507_091628(设备2)(通道0).mat';

load([pathname,filename_origin],'DataMemory');
figure
plot(DataMemory);

DataMemory = DataMemory + ones(16384,1)*0.02;
figure
plot(DataMemory);

DataMemory = DataMemory/0.06;
figure
plot(DataMemory);

DataMemory = DataMemory*255;
figure
plot(DataMemory);


load([pathname,filename],'name');
DataMemory2 = permute(name,[2,1]);
DataMemory3 = reshape(DataMemory2,[1,16384]);
figure
plot(DataMemory3);
