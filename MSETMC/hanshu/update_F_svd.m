function [F] = update_F_svd(fea,Z,F,num_view)
%UPDATE_H 此处显示有关此函数的摘要
%   此处显示详细说明
% for i=1:num_p
%     for j=1:num_view
%         F{i,j} = fea{j}*(A{i}*Z{i})';
%     end
% end

%% optimize F
for iv=1:num_view
    G = fea{iv}*(Z{iv}');
    [U,~,V] = svd(G,'econ');
    F{iv} = U*V';
end
end
