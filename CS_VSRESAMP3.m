function  [theta,KK,pos_r,le,pos_Ck] = CS_VSRESAMP3(y,A,th1)
  [y_rows,y_columns] = size(y);
    if y_rows<y_columns
        y = y';%y should be a column vector
    end
    [M,N] = size(A);%传感矩阵A为M*N矩阵
    theta = zeros(N,1);%用来存储恢复的theta(列向量)
    Pos_theta = [];%用来迭代过程中存储A被选择的列序号，此处为空
    r_n = y;%初始化残差(residual)为y
    C = zeros(2,M);
    R = zeros(M,2);
    P = zeros(2,M);
    i = 0;
    flag1 = 0;
    flag2 = 0;
    set = 0;
    S0 = round(M/(sqrt(N)));
    S1 = 0; 
  
    Stage = 0;%初始化Stage
    IterMax = M;%为什么是迭代M次？
    
%     K=1;
%     flag=0;
%    product = A'*r_n;%传感矩阵A各列与残差的内积，此时，product应是一个向量n*1
%    [val,pos]=sort(abs(product),'descend');%按列降序排列，val是得到的新矩阵，pos是原矩阵的每行数字序号在新矩阵中的排列位置 
%    while flag==0
%      C1=pos(1:K);
%     Ak=A(:,C1);
%     if  norm(Ak'*y)<0.9/sqrt(1.1)*norm(y)
%         K=K+1;
%         disp(K);
%     else
%         flag=1;
%     end
%     end
%      S0=K;
%      disp(S0);
     L = S0;%初始化步长(Size of the finalist in the first stage) 
     
     for ii=1:IterMax%最多迭代M次
        
        product = A'*r_n;%传感矩阵A各列与残差的内积，此时，product应是一个向量n*1
        [val,pos]=sort(abs(product),'descend');%按列降序排列，val是得到的新矩阵，pos是原矩阵的每行数字序号在新矩阵中的排列位置  

        if flag2 == 0
           Sk = pos(1:L);%选出最大的L个,即前L个
        else 
           L1 = round(0.7*L);
           Sk = pos(1:L1);  
        end

        %(2)Make Candidate List union是取并集运算，包含的是列序号
        Ck = union(Pos_theta,Sk); % 合并列序号
        pos_Ck(ii) = length(Ck);
        i = i+1;      
        if mod(i,2) == 1
%              C(1,1:length(Ck)) = Ck;
             P(1,1:length(Pos_theta)) = Pos_theta;
             R(:,1) = r_n;
        else
%             C(2,1:length(Ck)) = Ck;
             P(2,1:length(Pos_theta)) = Pos_theta;
             R(:,2) = r_n;
        end   
        %(3)Final Test
        if length(Ck)< M
            At = A(:,Ck);%将A的这几列组成矩阵At，包含的是被列序号所选择的列向量
        else
           theta_ls=0;
           break;
        end       
        %y=At*theta，以下求theta的最小二乘解(Least Square)
        theta_ls = (At'*At)^(-1)*At'*y;%最小二乘解
        [val,pos]=sort(abs(theta_ls),'descend');%降序排列,pos是序号
        F = Ck(pos(1:L)); %挑选最大的L个
        %(4)Compute Residue
        %A(:,F)*theta_ls是y在A(:,F)列空间上的正交投影
        theta_ls = (A(:,F)'*A(:,F))^(-1)*A(:,F)'*y;
        r_new = y - A(:,F)*theta_ls;%更新残差r      
        if ii == 1
        th1 = norm(r_new)*th1;     
        end
        %% 这里插入双阈值
        % 当前残差 < Th2
        if norm(r_new)<1e-6 %  新残差达到标准
          if flag1 == 1  % 满足第二次进入条件时，才可以退出循环
              if length(Temp(:,1)) < length(F) %  现在的K值和先前符合要求的K值大小比较，取较小者输出
                Pos_theta  = Temp(:,1)';
                theta_ls = Temp(:,2);
              else
                  Pos_theta = F;
              end
            break;  %  quit the iteration 终止迭代 
          end
          Temp(:,1) = F;  %  Temp作为临时变量存储第一次的稀疏信号在A中的序号
          Temp(:,2) = theta_ls;         
          if mod(i,2) == 1  %返回上一层支撑集
%               Ck = C(1,C(1,:)>0);
              Pos_theta = P(1,P(1,:)>0);
             r_n = R(:,1);
          else
%              Ck = C(2,C(2,:)>0);
              Pos_theta = P(2,P(2,:)>0);
             r_n = R(:,2);
          end  
          i = i-1;
          L=L-S1;            
          flag1 = 1;
        % Th2 < 当前残差 < Th1
        elseif norm(r_new)<th1          
           flag2 = flag2+1;
          if norm(r_new)<norm(r_n) 
             Pos_theta = F;
             r_n = r_new;
          else    
           Stage = Stage + 1;%Update the stage index 
           S = round(3*log(S0+Stage));
           S1 = S;
           pos_r(ii)=norm(r_new);
           if flag1 == 1 
               S1 = floor(0.2*S);
           end
            L = floor(L+S1);%Update the size of finalist
          end
        % 当前残差 > Th1
        else  
           if norm(r_new)<norm(r_n)
             Pos_theta = F;
             r_n = r_new;
           else    % norm(r_new)>=norm(r_n)                              
             Stage = Stage + 1;%Update the stage index 
             S = round(sqrt(S0^2+Stage));
             S1 = S;
             pos_r(ii)=norm(r_new);
             if flag1 == 1 
%                S1 = floor(0.45*S);
                S1 = floor((0.4-set)*S);
                set = set+0.06;
             end
             L = floor(L+S1);
           end
        end  
        if ii == IterMax%最后一次循环
           Pos_theta = F;%更新Pos_theta以与theta_ls匹配，防止报错
        end
     end %迭代次数的循环
    theta(Pos_theta)=theta_ls;%恢复出的theta
    le=norm(r_new);
    KK = length(Pos_theta);
end

 



