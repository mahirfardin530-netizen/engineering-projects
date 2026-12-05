function signature_recognition
clc; close all;

% Persistent variable works inside function
persistent sig_img

% Ask only once
if isempty(sig_img)
    [filename, pathname] = uigetfile({'*.png;*.jpg;*.jpeg','Image Files'}, ...
                                     'Select Signature Image');
    if isequal(filename,0)
        error('No image selected');
    end
    sig_img = imread(fullfile(pathname, filename));
end

sig = sig_img;

% Convert to grayscale manually
if ndims(sig) == 3
    sig = sig(:,:,1);
end

sig = double(sig);

% DSP smoothing
h = ones(3,3)/9;
sig_filt = conv2(sig, h, 'same');

% Edge detection (DSP)
[Gx, Gy] = gradient(sig_filt);
edges = sqrt(Gx.^2 + Gy.^2);

% Display results
figure;
subplot(1,3,1), imagesc(sig), colormap gray, axis off
title('Original Signature');

subplot(1,3,2), imagesc(sig_filt), colormap gray, axis off
title('Filtered Signature');

subplot(1,3,3), imagesc(edges), colormap gray, axis off
title('Edge Features');
end
