function kernel = gaussian_kernel(x1, x2, sigma)
    % x1: 第一个样本点
    % x2: 第二个样本点
    % sigma: 高斯核的标准差参数
    
    % 计算欧几里得距离的平方
    distance_squared = sum((x1 - x2).^2);
    
    % 计算高斯核值
    kernel = exp(-distance_squared / (2 * sigma^2));
end