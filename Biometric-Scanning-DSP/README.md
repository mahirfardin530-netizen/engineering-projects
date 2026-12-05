# Biometric Recognition Using Digital Signal Processing

## Project Overview

This academic project demonstrates Digital Signal Processing (DSP) techniques for processing four biometric image types: face, palm, retina, and handwritten signature.

The MATLAB scripts demonstrate image preprocessing, convolution-based smoothing, frequency-domain analysis, transform-based feature representation, and edge extraction.

## Project Modules

| Module | MATLAB file | Processing demonstrated |
|---|---|---|
| Face | `face_recognition.m` | Image resizing, convolution-based smoothing, 2D Discrete Cosine Transform (DCT), and extraction of a 20 × 20 coefficient region |
| Palm | `palm_processing.m` | Convolution-based smoothing and 2D FFT frequency-spectrum visualization |
| Retina | `retina_processing.m` | High-pass filtering for edge enhancement |
| Signature | `signature_recognition.m` | Convolution-based smoothing and gradient-magnitude edge extraction |

## Repository Structure

```text
Biometric-Scanning-DSP/
├── Code/
│   ├── face_recognition.m
│   ├── palm_processing.m
│   ├── retina_processing.m
│   ├── signature_recognition.m
│   ├── face.jpg
│   └── retina.jpg
├── Sample-Images/
│   ├── Face/face.jpg
│   ├── Palm/Palm.jpeg
│   ├── Retina/Retina.jpg
│   └── Signature/signature.png
└── README.md
```

The `face.jpg` and `retina.jpg` files are also kept inside `Code/` because the corresponding scripts read these filenames from the MATLAB current working folder.

## Requirements

- MATLAB
- MATLAB functions used by the scripts: `imread`, `imresize`, `conv2`, `dct`, `fft2`, `fftshift`, `gradient`, and plotting functions.

Depending on the MATLAB installation, `dct` may require the relevant toolbox.

## How to Run

1. Download or clone this repository.
2. Open MATLAB.
3. Set the MATLAB Current Folder to the repository's `Code` directory.
4. Run the required script in the Command Window:

```matlab
face_recognition
palm_processing
retina_processing
signature_recognition
```

5. For palm and signature processing, select the relevant sample image when the file-selection dialog appears.

Run one script at a time. The scripts display the original image and the corresponding processed output or frequency/feature visualization.

## Notes and Scope

- This repository contains MATLAB processing demonstrations for four biometric modalities.
- The current scripts demonstrate DSP-based image processing and feature visualization. They do not implement a complete biometric enrollment, database-matching, identity-verification, or accuracy-evaluation pipeline.
- The provided sample images are included for demonstration and testing.
- No external dataset or trained machine-learning model is included.

## Authors

- Mahir Fardin Ayat
- Shafin Sanwar
- MD Redwanul Islam
- MD Mazharul Islam
- Khondokar Salman Hasib
