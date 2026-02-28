function [F, Z] = initialize_F_Z(fea, num_view, m, num_sample)
    % 初始化 F 和 Z 为随机非负矩阵
    F = cell(num_view, 1);
    Z = cell(num_view, 1);
    rng('default'); % 为了可重复性，可以设定随机种子
    
    for v = 1:num_view
        % 初始化 Z{v} 为非负随机矩阵，维度为 m x num_sample
        Z{v} = rand(m, num_sample);
        
        % 初始化 F{v} 为非负随机矩阵，维度为 size(fea{v},1) x m
        F{v} = rand(size(fea{v},1), m);
        
        % 归一化 F 和 Z 的值以避免初始值过大或过小
        F{v} = NormalizeFea(F{v}, 0);
        Z{v} = NormalizeFea(Z{v}, 1);
    end
end
