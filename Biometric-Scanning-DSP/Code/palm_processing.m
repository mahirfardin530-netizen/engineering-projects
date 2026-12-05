function palm_processing
clc; close all;

persistent palm_img

% Ask only once
if isempty(palm_img)
    [filename, pathname] = uigetfile({'*.png;*.jpg;*.jpeg','Image Files'}, ...
                                     'Select Palm Image');
    if isequal(filename,0)
        error('No image selected');
    end
    palm_img = imread(fullfile(pathname, filename));
end

palm = palm_img;

% Convert to grayscale manually
if ndims(palm) == 3
    palm = palm(:,:,1);
end

palm = double(palm);

% DSP smoothing
h = ones(5,5)/25;
palm_filt = conv2(palm, h, 'same');

% Frequency-domain analysis
fft_palm = fftshift(fft2(palm_filt));

% Display
figure;
subplot(1,3,1), imagesc(palm), colormap gray, axis off
title('Palm Image');

subplot(1,3,2), imagesc(palm_filt), colormap gray, axis off
title('Filtered Palm');

subplot(1,3,3), imagesc(log(abs(fft_palm))), colormap gray, axis off
title('Palm Frequency Spectrum');
end
