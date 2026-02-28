% function v = power_method_to_make_positive_definite(P, max_iter, tolerance)
%     % P: 输入矩阵 P
%     % max_iter: 最大迭代次数
%     % tolerance: 收敛容忍度
%     % 返回调整后的标量 v 使得 ~P = vI - P 为正定矩阵
%     
%     % 初始化随机向量 v0
%     n = size(P, 1);
%     v0 = randn(n, 1);
%     
%     % 初始化 prev_lambda
%     prev_lambda = 0;
%     
%     % 进行幂方法迭代，找到最大特征值
%     for iter = 1:max_iter
%         % 计算当前向量的乘积
%         v1 = P * v0;
%         
%         % 计算向量的范数（归一化）
%         v1_norm = norm(v1);
%         v0 = v1 / v1_norm;
%         
%         % 计算当前的特征值估计
%         lambda_max = v1' * v0;
%         
%         % 判断是否收敛
%         if iter > 1 && abs(lambda_max - prev_lambda) < tolerance
%             break;
%         end
%         prev_lambda = lambda_max;
%     end
%     
%     % 根据最大特征值选择合适的 v
%     % 使得 ~P = vI - P 是正定的，即 v > lambda_max
%     v = lambda_max + lambda_max/10;  % 选择一个大于最大特征值的 v
% end
function v = power_method_to_make_positive_definite(Q, max_iter, tolerance)
    % Q: 输入的对角矩阵的对角元素（向量形式）
    % max_iter: 最大迭代次数
    % tolerance: 收敛容忍度
    % 返回调整后的标量 v，使得 M = vI - P 为正定矩阵
    
    % 初始化随机向量 v0
    n = length(Q);
    v0 = randn(n, 1);
    
    % 初始化 prev_lambda
    prev_lambda = 0;
    
    % 进行幂方法迭代，找到最大特征值
    for iter = 1:max_iter
        % 对角矩阵乘法简化为逐元素相乘
        v1 = Q .* v0;  % 等价于 P * v0
        
        % 计算向量的范数（归一化）
        v1_norm = norm(v1);
        v0 = v1 / v1_norm;
        
        % 计算当前的特征值估计
        lambda_max = v1' * v0;
        
        % 判断是否收敛
        if iter > 1 && abs(lambda_max - prev_lambda) < tolerance
            break;
        end
        prev_lambda = lambda_max;
    end
    
    % 根据最大特征值选择合适的 v
    % 使得 M = vI - P 是正定的，即 v > lambda_max
    v = lambda_max + lambda_max / 10;  % 选择一个大于最大特征值的 v
end
