function hat_y=CGOMP(y,T,K,N,M)
hat_y=zeros(1,N);                                 %  待重构的谱域(变换域)向量                     
Aug_t=[];                                           %  增量矩阵(初始值为空矩阵) 
pos_array=[];
m=K;                                            %  算法迭代次数(m>=K)，设x是K-sparse的 
r_n=y;%  残差值
sig_pos_lt=[];                         % significant pos for last time iteration
s=50;
for times=1:m                                    %  迭代次数(有噪声的情况下,该迭代次数为K)
     product = T'*r_n;   
    [val,pos]=sort(abs(product),'descend');%降序排列  
        Sk = union(pos_array,pos(1:s));%选出最大的S个  
        if length(Sk)==length(pos_array)  
            if times == 1  
                aug_y = 0;  
            end  
            break;  
        end  
        if length(Sk)>M  
            if times == 1  
                aug_y = 0;  
            end  
            break;  
        end  
         Aug_t=T(:,Sk);%将A的这几列组成矩阵At  
        %y=At*theta，以下求theta的最小二乘解(Least Square)  
        aug_y = (Aug_t'*Aug_t)^(-1)*Aug_t'*y;%最小二乘解  
        %At*theta_ls是y在At)列空间上的正交投影  
        r_n = y - Aug_t*aug_y;%更新残差  
        pos_array = Sk;
        pos1=find(pos_array>0.1*mean(pos_array));
 pos2=pos1(abs(aug_y(pos1))>0.1*mean(abs(aug_y)));
        if norm(r_n)<1e-6  
            break;%quit the iteration  
        end  
end
aug_y(pos2)=0;
hat_y(pos_array)=aug_y;%恢复出的theta
end