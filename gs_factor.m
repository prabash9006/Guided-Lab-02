function [Q, R] = gs_factor(A)
% [Q, R] = gs_factor(A)
% Computes the QR factorization of matrix A such that A = Q*R.
% Q has orthonormal columns and R is upper triangular.
% 
% Prabash Premarathna
% February 15, 2026

[m, n] = size(A);
Q = zeros(m, n);
R = zeros(n, n);

for k = 1:n
    xk = A(:, k); % Start with the k-th column of A [cite: 118]
    for l = 1:k-1
        R(l, k) = Q(:, l)' * xk; % Record the projection in R [cite: 112]
        xk = xk - R(l, k) * Q(:, l); % Subtract projection to maintain orthogonality [cite: 112]
    end
    
    R(k, k) = norm(xk); % Compute the L2 norm of the remaining vector [cite: 112]
    
    if R(k, k) > 0 % Avoid division by zero [cite: 146]
        Q(:, k) = xk / R(k, k); % Normalize to get the k-th column of Q [cite: 118]
    else
        Q(:, k) = zeros(m, 1); % If norm is zero, set Q column to zero [cite: 119]
    end
end