function [W_sam,W_sam_xiangliang,W_sam_quanzhong] = update_W_sam_huatu(canshu_sam,num_view,num_sam,Z,W_sam)
W_sam_xiangliang = cell(num_view,num_view);
W_sam_quanzhong = cell(num_view,num_view);
for v = 1:num_view
    for w = 1:num_view
        W_sam_lieF = zeros(num_sam,1);%用来存储每列的F范数
        W_sam_ii = zeros(num_sam,1);
        if w~=v
            Zv_Zw = Z{v}-Z{w};
            temp1 = Zv_Zw;
            for ind = 1:size(temp1,2)
                W_sam_lieF(ind) = norm(temp1(:, ind), 'fro')^2;
            end
            W_sam_lieF = W_sam_lieF';
            W_sam_lieF = mapminmax(W_sam_lieF, 0, 1);
            W_sam_lieF= W_sam_lieF';
            
            me = (1+exp(-1*canshu_sam));
            for ind = 1:size(W_sam_lieF,1)
                de = (1+exp(W_sam_lieF(ind)-canshu_sam));
                W_sam_ii(ind) = me/de;
            end
            W_sam_xiangliang{v,w} = W_sam_ii;
            W_sam_quanzhong{v,w} = W_sam_xiangliang{v,w}';
            W_sam{v,w} = sqrt(W_sam_ii');
%             disp("w_sam的向量形式")
%             disp(W_sam{v,w});
        else
            continue;
        end
    end
end