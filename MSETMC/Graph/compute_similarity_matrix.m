function [similarity_matrix] = compute_similarity_matrix(matrix,sigma)
n = size(matrix, 1);
dist = max(max(matrix)) - min(min(matrix));
m01 = (matrix - min(min(matrix)))/dist;
matrix_guiyi = 2 * m01 - 1;
similarity_matrix = zeros(n,n);

for i = 1:n
    for j = 1:n
    % 计算每行向量与其他向量的距离，不包括自身
        similarity_matrix(i, j) = gaussian_kernel(matrix_guiyi(i, :), matrix_guiyi(j, :),sigma);
    end
end
similarity_matrix = similarity_matrix-diag(diag(similarity_matrix));


