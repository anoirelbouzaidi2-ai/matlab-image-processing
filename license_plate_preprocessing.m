% Mini-project 2: license plate preprocessing for character extraction
% MATLAB - Image Processing Toolbox

plaque = imread('plaque.jpg');
plaque1 = rgb2gray(plaque);
figure(1), imshow(plaque1)

% Histogram to choose the binarization threshold
histogramme = imhist(plaque1);
figure(2), plot(histogramme)

% Manual thresholding (50/256), chosen from the histogram
lvl = 50/256;
A = im2bw(plaque1, lvl);
figure(3), imshow(A)

% Invert (characters become white) and clear the border
B = imclearborder(~A);
figure(4), imshow(B)

% Morphological opening: remove small isolated points
er = imerode(B, strel('square', 2));
ouv = imdilate(er, strel('square', 2));
figure(5), imshow(ouv)

% Morphological closing: fill small cuts in the characters
dl = imdilate(ouv, strel('square', 1));
ferm = imerode(dl, strel('square', 1));
figure(6), imshow(ferm)

% Skeletonization: thin the characters to one-pixel strokes
sq = bwmorph(ferm, 'skel', 20);
figure(7), imshow(sq)
