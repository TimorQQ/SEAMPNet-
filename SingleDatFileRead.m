%
%函数说明
%仅适用于文件夹下含有一个dat数据的情况;
%找到对应文件夹下的dat文件，并读出数据。
%

function [Data,DataSize] = SingleDatFileRead( DataPath )
%UNTITLED Summary of this function goes here
%   Detailed explanation goes here
dirOutput = dir(fullfile(DataPath,'*.dat'));
fileName = {dirOutput.name};
 %fileName = dirOutput.name;
DataSize = dirOutput.bytes;
InfoSize = mod(DataSize,100);

fid = fopen(fullfile(DataPath,dirOutput.name), 'r', 'l');      %依次打开每个文件句柄
    DataSize=(DataSize - InfoSize)/4;        %每4个字节为1个数据，字节数到采集数据个数的转化，前11个数据无效
    fseek(fid, InfoSize, 'bof');        %根据文件格式，略去前44个字节
    Data=fread(fid, DataSize, '*float32');     %读取剩余的字节数据
    fclose(fid);
end