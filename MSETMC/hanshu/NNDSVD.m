function [F_init, Z_init] = NNDSVD(X, k)
    % Perform SVD on X
    [U, S, V] = svd(X, 'econ');
    
    % Take the first k singular values/vectors
    U = U(:, 1:k);
    S = S(1:k, 1:k);
    V = V(:, 1:k);
    
    % Initialize F and Z with non-negative values
    F_init = max(U * sqrt(S), 0);
    Z_init = max(sqrt(S) * V', 0);
end
