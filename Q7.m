% 1. Load your image
rgbImg = imread('C:\Users\praba\Downloads\my_image.jpg'); 
imshow(rgbImg)
% 2. Process for SVD
bwImg = rgb2gray(rgbImg); 
imData = double(bwImg); 

% 3. Decompose
[U, S, V] = svd(imData); 

% 4. Choose a compression level (ns)
% Try 50 to see if it looks blurry
ns = 50; 
imCompressed = U(:, 1:ns) * S(1:ns, 1:ns) * V(:, 1:ns)'; 

% 5. Show your work
figure();
colormap(gray(256));
image(imCompressed);
axis image;
title(['Compressed with ', num2str(ns), ' singular values']);

% 6. Calculate Space Savings (The requirement for Ex 7)
[M, N] = size(imData);
original_size = M * N;
compressed_size = ns * (M + N + 1);
savings = (1 - (compressed_size / original_size)) * 100;

fprintf('Original values: %d\n', original_size);
fprintf('Compressed values: %d\n', compressed_size);
fprintf('You saved %.2f%% of space!\n', savings);
