function [Q, R] = householder_qr(A)
    [m, n] = size(A);
    R = A;
    Q = eye(m);
    for k = 1:min(m-1, n)
        % Create the Householder vector v
        x = R(k:m, k);
        v = x;
        v(1) = v(1) + sign(x(1)) * norm(x);
        v = v / norm(v);
        
        % Apply the reflection to R and Q
        R(k:m, k:n) = R(k:m, k:n) - 2 * v * (v' * R(k:m, k:n));
        Q(k:m, :) = Q(k:m, :) - 2 * v * (v' * Q(k:m, :));
    end
    Q = Q'; % Adjust Q to be the final orthogonal matrix
end