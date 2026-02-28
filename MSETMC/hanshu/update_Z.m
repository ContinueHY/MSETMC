function [shuchu] = update_Z(alpha,beita,gama,kesi,lambda,X,F,Z,G,W_sam,num_view,num_sam)
shuchu = cell(num_view,1);
temp1 = 0;
temp2 = 0;
temp3 = 0;
danwei_I = ones(num_sam,1);
for i=1:num_view
    for j =1:num_view
        if j ~= i
            temp1 = temp1 + W_sam{i,j}.*Z{j}';
            temp2 = temp2 + W_sam{i,j};
            temp3 = temp3 + Z{j}';
        else
            continue;
        end
    end
    two_Q = 2*alpha(i)*alpha(i)*X{i}'*F{i}+lambda*G{i}'+2*kesi*beita*temp1-kesi*gama*temp3;
    P = (lambda/2)*danwei_I  + kesi*beita*temp2;
    max_iter = 1000;  % 最大迭代次数
    tolerance = 1e-6;  % 收敛容忍度
    v = power_method_to_make_positive_definite(P, max_iter, tolerance);
    P_zhengding = v*danwei_I - P;
    two_PZT = 2*P_zhengding.*Z{i}';
    FF = two_PZT + two_Q;
    [U,~,V] = svd(FF,'econ');
    ZZZ = U*V';
    shuchu{i} = ZZZ';
end
end
