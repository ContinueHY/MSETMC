function [Z] = main(num_cluster,fea,beita,gama,m,kesi,lambda,ro)%fea=dv*n
%OPM 此处显示有关此函数的摘要 数据矩阵行数表示特征维度数，列数表示样本数
%   此处显示详细说明
maxIter = 30;
num_view = length(fea);
num_sample = size(fea{1},2);

% initialize alpha,F,Z,W_fea,W_sam,alpha,
alpha = ones(num_view,1)/num_view;
W_sam = cell(num_view,num_view);
F = cell(num_view,1);
G = cell(num_view,1);
Y = cell(m,1);
Z = cell(num_view,1);
canshu_sam=0.2;
cnt1 = ones(num_view,1);
cnt2 = ones(num_view,1);
cnt3 = ones(num_view,1);
cnt4 = 0;
for j = 1:num_view
    di=size(fea{j},1);
    F{j}=zeros(di,m);
    %          F{i,j}=zeros(di,i*num_cluster);
end
for i=1:num_view
    Z{i} = zeros(m,num_sample);
    %     A{i} = zeros(i*num_cluster,i*num_cluster);
    G{i} = zeros(m,num_sample);
    
    if m<=num_sample
        for j=1:m
            Z{i}(j,j)=1;
        end
    else
        for j=1:num_sample
            Z{i}(j,j)=1;
        end
    end
end
for i = 1:num_view
    for j = 1:num_view
%         W_sam{i, j} = eye(num_sample); % n × n 的单位矩阵
        W_sam{i, j} = zeros(1,num_sample);
    end
end
%初始化G_tensor
G_tensor = cat(3, G{:,:});
gX = [m, num_sample, num_view];

flag = 1;
iter = 0;

while flag
    iter = iter + 1;
    %% update F
    F = update_F(fea,Z,F,num_view);
    %% update W_SAM
    [W_sam,W_sam_xiangliang] = update_W_sam(canshu_sam,num_view,num_sample,Z,W_sam);
    %% update Z
    Z = update_Z(alpha,beita,gama,kesi,lambda,fea,F,Z,G,W_sam_xiangliang,num_view,num_sample);
    Z_tensor = cat(3, Z{:,:});
    %% update G
    Z_tensor=Z_tensor(:);
    canshu = ro/lambda;
    [g, cnt4,Y_tensor] = wshrinkObj(Z_tensor,canshu,gX,0,3);%将矩阵Z转置后作为侧切片堆叠成张量，堆叠好后探究前切片的核范数以探究高阶信息。
    G_tensor = reshape(g,gX);
    for i=1:num_view
        G{i}=G_tensor(:,:,i);
    end
    for i = 1:m
        Y{i} = Y_tensor(:,:,i);
    end
    
    for v = 1:num_view
        cnt1(v)= sum(sum((fea{v}-F{v}*Z{v}).^2));
        cnt2(v) = sum(sum((Z{v}-G{v}).^2));
        %         % 计算矩阵的奇异值
        %         singular_values = svd(G{v});
        %         % 计算奇异值的和，即核范数
        %         cnt3(v) = sum(singular_values);
    end
    alpha = update_alpha(cnt1,num_view);
    %     obj(iter) = cal_obj(num_view,num_sample,cnt1,cnt2,cnt3,alpha,beita,gama,kesi,lambda,ro,Z,W_sam,W_sam_xiangliang,canshu_sam);
    obj(iter) = cal_obj_1(num_view,num_sample,cnt1,cnt2,cnt4,alpha,beita,gama,kesi,lambda,ro,Z,W_sam,W_sam_xiangliang,canshu_sam);
    %     disp(obj(iter));
    
    % 处理 W_sam_xiangliang
    flag_sam = true;
    for k = 1:num_view
        if ~all(W_sam_xiangliang{k} > 0.9999)
            flag_sam = false;
            break;
        end
    end
    if ~flag_sam
        canshu_sam = canshu_sam * 1.2;
    else
        fprintf('第%d\t次W_sam全为1',iter);
    end
    %判断收敛
        if (iter>2) && (abs((obj(iter)-obj(iter-1))/(obj(iter)))<1e-5 || iter>maxIter)
            flag =0;
        end
%     tp_rank=rank(G{1});
%     if tp_rank<1.2*num_cluster
%         flag=0;
%     end
end
% disp(iter);
% disp(obj(iter));
