clc; clear; close all;

% Step 1: Read image
img = imread('face.jpg');

% Convert to grayscale manually
if ndims(img) == 3
    img = img(:,:,1);
end

img = imresize(img,[128 128]);
img = double(img);

% Step 2: DSP smoothing using convolution
h = ones(3,3)/9;
img_filt = conv2(img,h,'same');

% Step 3: 2D DCT using 1D DCT (NO TOOLBOX)
dct_temp = dct(img_filt);        % DCT on rows
dct_img  = dct(dct_temp')';      % DCT on columns

% Step 4: Feature extraction
features = dct_img(1:20,1:20);

% Display results
figure;
subplot(2,2,1), imagesc(img), colormap gray, axis off
title('Original Face');

subplot(2,2,2), imagesc(img_filt), colormap gray, axis off
title('Filtered Face');

subplot(2,2,3), imagesc(log(abs(dct_img))), colormap gray, axis off
title('DCT Spectrum');

subplot(2,2,4), imagesc(features), colormap gray, axis off
title('Extracted Features');
