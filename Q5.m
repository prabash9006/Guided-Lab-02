% 1. Compute the SVD of matrix A
[U, S, V] = svd(A);

% 2. Create the pseudo-inverse of S (S_plus)
% We take the reciprocal of non-zero singular values
S_plus = S'; % Start with the correct shape
tolerance = max(size(A)) * eps(norm(diag(S))); % Define a numerical threshold
S_plus(S > tolerance) = 1 ./ S(S > tolerance); % Invert non-zero values

% 3. Calculate the solution x using the expression from Exercise 5
% Note: U' in Matlab is the conjugate transpose (U_dagger)
x = V * S_plus * U' * b;