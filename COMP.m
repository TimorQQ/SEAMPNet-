function hat_y=COMP(y,T,K,N,M)
hat_y=zeros(1,N);                                 %  待重构的谱域(变换域)向量                     
Aug_t=[];                                           %  增量矩阵(初始值为空矩阵) 
pos_array=[];
m=K; 
r_n=y;%  残差值
sig_pos_lt=[];                         % significant pos for last time iteration
for times=1:K                          % number of iterations     
    product=abs(T'*r_n);
    
    [val,pos]=max(product);                       %  最大投影系数对应的位置
    Aug_t=[Aug_t,T(:,pos)];                   %  矩阵扩充
    T(:,pos)=zeros(M,1);                      %  选中的列置零（实质上应该去掉，为了简单将其置零）
    aug_y=(Aug_t'*Aug_t)^(-1)*Aug_t'*y;           %  最小二乘,使残差最小
    r_n=y-Aug_t*aug_y;                            %  残差
    pos_array(times)=pos;                         %  纪录最大投影系数的位置
     pos1=find(pos_array>0.8*mean(pos_array));
 pos2=pos1(abs(aug_y(pos1))>0.1*mean(abs(aug_y)));
 if norm(r_n)<1e-6
            break;%quit the iteration
 end   
end
aug_y(pos2)=0;
hat_y(pos_array)=aug_y;                           %  重构的向量
end