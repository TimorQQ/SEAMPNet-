function hat_y=CCoSaMP(y,T,K,N)
hat_y=zeros(1,N);                                 %  待重构的谱域(变换域)向量                     
Aug_t=[];                                           %  增量矩阵(初始值为空矩阵) 
pos_array=[];
m=K; 
r_n=y;%  残差值
sig_pos_lt=[];                         % significant pos for last time iteration
for times=1:K                          % number of iterations
    
    product=abs(T'*r_n);
    [val,pos]=sort(product,'descend');
    sig_pos_cr=pos(1:2*K);             % significant pos for curretn iteration
    
    sig_pos=union(sig_pos_cr,sig_pos_lt);
    
    Aug_t=T(:,sig_pos);            % current selected entries of T_Mat 
    
    aug_y_cr=zeros(m,1);               
    aug_y_cr(sig_pos)=(Aug_t'*Aug_t)^(-1)*Aug_t'*y;  % temp recovered x (sparse)
    
    [val,pos]=sort(abs(aug_y_cr),'descend');
    
    hat_y=zeros(1,N);
    hat_y(pos(1:K))=aug_y_cr(pos(1:K));% recovered x with s sparsity  
    
    sig_pos_lt=pos(1:K);               % refresh the significant positions
    
    r_n=y-T*hat_y';
    if norm(r_n)<1e-6
            break;%quit the iteration
    end
    pos1=sig_pos>0.21*mean(sig_pos);
end
 hat_y(pos1)=0;
end