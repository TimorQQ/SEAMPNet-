function Q = gramschmidt(A)
    % A是需要正交化的矩阵
    [m, n] = size(A); % m是行数，n是列数
    Q = zeros(m, n); % 初始化正交矩阵Q
 
    for j = 1:n
        v = A(:, j); % 取A的第j列作为正交基
        for i = 1:j-1
            % 将已处理的行的投影结果从v中减去
            v = v - (Q(:, i)' * v) * Q(:, i);
        end
        % 归一化处理后的向量
        Q(:, j) = v / norm(v);
    end
end