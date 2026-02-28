function auto_similarity_matrix = compute_auto_similarity_matrix(matrix,k)
kesi = 0.0001;
n = size(matrix, 1);
nearest_indices = zeros(n, k); % 矩阵的每行用于存储每个样本最近的k个向量的行索引
nearest_distances = zeros(n, k);%矩阵的每行用于存储每个样本最近的k个向量到当前样本的距离
distance_matrix = zeros(n, n);%距离矩阵
auto_similarity_matrix = zeros(n, n);%自适应相似度矩阵

for i = 1:n
    % 计算每行向量与其他向量的距离，不包括自身
    distances = pdist2(matrix, matrix(i, :)); 
    distance_matrix(i, :) = distances';
    % 将距离和行索引放在一起
    distances_with_index = [(1:n)' distances];
    % 根据距离排序
    sorted_distances = sortrows(distances_with_index, 2);
    % 获取最近的k个向量的行索引
    nearest_indices(i, :) = sorted_distances(2:k+1, 1)';
    nearest_distances(i, :) = sorted_distances(2:k+1, 2)';
end

%每个样本距离第k个的样本
k_dis = zeros(n, 1);
for i = 1:n
    k_dis(i) = nearest_distances(i, k);
end

%构建自适应相似度矩阵
for i = 1:n
    for j = 1:n
                auto_similarity_matrix(i, j) = exp(-power(distance_matrix(i,j),2)/((k_dis(i)*k_dis(j))+kesi));
    end
end
auto_similarity_matrix = auto_similarity_matrix-diag(diag(auto_similarity_matrix));
%{
% 输出每行最近的k个向量
for i = 1:size(matrix, 1)
    fprintf('行 %d 的最近的 %d 个向量：\n', i, k);
    disp(matrix(nearest_indices(i, :), :));%选第k个样本只要matrix(nearest_indices(i, k), :)就可以
    fprintf('行 %d 的最近的 %d 个向量的距离：\n', i, k);
    disp(nearest_distances(i, :));%选第k个距离只要nearest_distances(i, k)就可以
end
%}
