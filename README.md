# MATLAB Image Processing Mini-Projects

Two image processing mini-projects carried out at ENIB (2026) with MATLAB and the Image Processing Toolbox: cancer cell detection by segmentation, and license plate preprocessing for character extraction.

## Mini-project 1: Cell detection by segmentation

`src/cell_segmentation.m`

The image `cell.tif` contains a cancer cell in the centre and a second cell partially visible in the top-left corner. The goal is to keep only the first one and display its contour.

Processing chain:
1. Sobel edge detection, with the automatic threshold halved to catch weak contours.
2. Morphological closing (square structuring element, side 4) to connect fragmented contours.
3. Hole filling (`imfill`) so the cell becomes a solid object.
4. Morphological opening (side 2) to smooth the border.
5. Removal of border objects (`imclearborder`) to eliminate the partial second cell.
6. Perimeter extraction (`bwperim`) and overlay on the original image.

The contour follows the cell shape correctly, including its extensions at the bottom left.

## Mini-project 2: License plate preprocessing

`src/license_plate_preprocessing.m`

The image `plaque.jpg` shows the plate "8454WWN77". The expected result is a binary image with white characters on a black background, ready for reading.

Processing chain:
1. Conversion to grayscale.
2. Histogram visualisation to choose the threshold.
3. Manual binarization (threshold 50/256, chosen from the histogram).
4. Inversion and border clearing to remove the background and bumper marks.
5. Morphological opening (side 2) to remove small isolated points.
6. Morphological closing to fill small cuts in the characters.
7. Skeletonization (`bwmorph`, 20 iterations) to thin the characters to one-pixel strokes while keeping them readable.

The manual threshold is adapted to this image; for different lighting it should be recomputed, for example with Otsu's method.

## Technologies

MATLAB, Image Processing Toolbox, edge detection (Sobel), mathematical morphology, thresholding, skeletonization.

## Report

The full report (in French) is in `docs/Rapport_Mini_projets1.pdf`.

## Authors

Anouar EL BOUZAIDI and Kerianne NGAMENI NGUEKO — ENIB, image processing module, 2026.
