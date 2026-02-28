function f = compute_f1(num_sam, r, c)
    % 输入参数:
    % r - 向量 r, 维度为 m x 1
    % s - 向量 s, 维度为 n x 1
    % c - 参数 c，一个标量
    
    % 初始化求和结果
    sum_r = 0;
    
    % 计算关于 r 的部分
    for i = 1:num_sam
        sum_r = sum_r + (1 + exp(-c)- r(i)) * log(1 + exp(-c)- r(i))+ r(i) * log(r(i)) - c * r(i);
    end
    f = sum_r;
end
