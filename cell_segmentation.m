% Mini-project 1: cancer cell detection by image segmentation
% MATLAB - Image Processing Toolbox

cell = imread('cell.tif');
figure(1), imshow(cell)

% Sobel edge detection, threshold halved to catch weak contours
[A, s] = edge(cell, 'sobel');
B = edge(cell, 'sobel', s/2);
figure(2), imshow(B)

% Morphological closing: connect fragmented contours
dl = imdilate(B, strel('square', 4));
ferm = imerode(dl, strel('square', 4));
figure(3), imshow(ferm)

% Fill holes: the cell becomes a solid object
C = imfill(ferm, 'holes');
figure(4), imshow(C)

% Morphological opening: smooth the border
er = imerode(C, strel('square', 2));
ouv = imdilate(er, strel('square', 2));
figure(5), imshow(ouv)

% Remove objects touching the border (partial second cell)
D = imclearborder(ouv);
figure(6), imshow(D)

% Extract the perimeter and overlay it on the original image
E = bwperim(D);
F = cell;
F(E) = 255;
figure(7), imshow(F)
