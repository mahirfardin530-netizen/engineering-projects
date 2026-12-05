function retina_processing
clc; close all;

% Reuse face image for retina DSP demonstration
img = imread('retina.jpg');


if ndims(img) == 3
    img = img(:,:,1);
end

img = double(img);

% High-pass filtering (DSP)
h = [-1 -1 -1;
     -1  8 -1;
     -1 -1 -1];

retina_edges = conv2(img, h, 'same');

figure;
subplot(1,2,1)
imagesc(img), colormap gray, axis off
title('Input Image (Retina Demonstration)')

subplot(1,2,2)
imagesc(retina_edges), colormap gray, axis off
title('High-Pass Filtered Output')
end
