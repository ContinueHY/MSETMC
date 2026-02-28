function obj = cal_obj(num_view,num_sam,cnt,cnt2,cnt3,alpha,beita,gama,kesi,lambda,ro,Z,W_sam,W_sam_xiangliang,canshu_sam)
obj = 0;
% 创建两个矩阵来存储a和b的值
A_matrix = zeros(num_view, num_view); % 存储a的值
B_matrix = zeros(num_view, num_view); % 存储b的值
C_matrix = zeros(num_view, num_view);
for v=1:num_view
    temp1 = 0;
    for w=1:num_view
        if w~=v
            % 计算并存储a的值
            A_matrix(v,w) = sum(sum(((Z{v}-Z{w})*W_sam{v,w}).^2));
            % 计算并存储b的值
            B_matrix(v,w) = trace(Z{v}*Z{w}');
            % 计算c
            C_matrix(v,w) = compute_f1(num_sam,W_sam_xiangliang{v,w},canshu_sam);
            % 使用存储的值进行计算
            temp1 = temp1 + beita*A_matrix(v,w) + gama*B_matrix(v,w) + beita*C_matrix(v,w);
        else
            continue;
        end
    end
    obj = obj + alpha(v)*alpha(v)*cnt(v)+ kesi*temp1+(lambda/2)*cnt2(v)+ro*cnt3(v);
end
end
