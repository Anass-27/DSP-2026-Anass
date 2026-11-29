%% Lab 7 - Traditional vs AI Gaussian Filters

clear; clc; close all;

% Fixed random seed
rng(42);

%% 1) Load image and add Gaussian noise

originalImage = im2double(imread('cameraman.tif'));

% Define the noise standard deviation
noiseSigma = 0.04;

% Add Gaussian noise
noisyImage = imnoise(originalImage, 'gaussian', 0, noiseSigma^2);

% Display original and noisy images
figure('Name', 'Gaussian Noise Denoising Comparison');

subplot(1, 4, 1);
imshow(originalImage);
title('Original Image');

subplot(1, 4, 2);
imshow(noisyImage);
title('Noisy Image');
%% 2) Traditional Filter (Adaptive Wiener Filter)

% Apply Wiener filter using a 5x5 neighbourhood
% Use the known Gaussian noise variance

traditionalFiltered = wiener2(noisyImage, [5 5], noiseSigma^2);

% Display the traditional filter result

subplot(1, 4, 3);
imshow(traditionalFiltered);
title('Traditional (Wiener) Filter');

%% 3) AI Filter (Pre-trained DnCNN)

% Load the pre-trained denoising CNN model
net = denoisingNetwork('DnCNN');

% Apply the deep learning filter
aiFiltered = denoiseImage(noisyImage, net);

% Display the result of the AI filter
subplot(1, 4, 4);
imshow(aiFiltered);
title('AI (DnCNN) Filter');
%% 4) Quantitative Evaluation (MSE, PSNR and SSIM)

% Calculate metrics for the noisy image
mseNoisy = immse(noisyImage, originalImage);
psnrNoisy = psnr(noisyImage, originalImage);
ssimNoisy = ssim(noisyImage, originalImage);

% Calculate metrics for the traditional Wiener filter
mseTraditional = immse(traditionalFiltered, originalImage);
psnrTraditional = psnr(traditionalFiltered, originalImage);
ssimTraditional = ssim(traditionalFiltered, originalImage);

% Calculate metrics for the AI DnCNN filter
mseAI = immse(aiFiltered, originalImage);
psnrAI = psnr(aiFiltered, originalImage);
ssimAI = ssim(aiFiltered, originalImage);

% Display the metrics
fprintf('\n--- Image Quality Metrics Comparison ---\n');

fprintf('%-22s | %10s | %10s | %10s\n', ...
    'Method', 'MSE', 'PSNR (dB)', 'SSIM');

fprintf('-------------------------------------------------------------\n');

fprintf('%-22s | %10.6f | %10.4f | %10.4f\n', ...
    'Noisy Image', mseNoisy, psnrNoisy, ssimNoisy);

fprintf('%-22s | %10.6f | %10.4f | %10.4f\n', ...
    'Traditional (Wiener)', mseTraditional, ...
    psnrTraditional, ssimTraditional);

fprintf('%-22s | %10.6f | %10.4f | %10.4f\n', ...
    'AI (DnCNN)', mseAI, psnrAI, ssimAI);

%% 5) Additional Traditional Filters

% Mean filter
meanKernel = fspecial('average', [5 5]);
meanFiltered = imfilter(noisyImage, meanKernel, 'replicate');

% Median filter
medianFiltered = medfilt2(noisyImage, [5 5], 'symmetric');

% Gaussian filter
gaussianFiltered = imgaussfilt(noisyImage, 1, 'FilterSize', 5);

% Display all filtering results
figure('Name', 'Complete Filter Comparison', ...
    'Position', [100 100 1200 700]);

subplot(2, 4, 1);
imshow(originalImage);
title('Original Image');

subplot(2, 4, 2);
imshow(noisyImage);
title('Noisy Image');

subplot(2, 4, 3);
imshow(meanFiltered);
title('Mean Filter');

subplot(2, 4, 4);
imshow(medianFiltered);
title('Median Filter');

subplot(2, 4, 5);
imshow(gaussianFiltered);
title('Gaussian Filter');

subplot(2, 4, 6);
imshow(traditionalFiltered);
title('Wiener Filter');

subplot(2, 4, 7);
imshow(aiFiltered);
title('AI (DnCNN) Filter');

sgtitle('Traditional vs AI Gaussian Noise Denoising');

%% 6) Complete Quantitative Evaluation

% Calculate metrics for the Mean filter
mseMean = immse(meanFiltered, originalImage);
psnrMean = psnr(meanFiltered, originalImage);
ssimMean = ssim(meanFiltered, originalImage);

% Calculate metrics for the Median filter
mseMedian = immse(medianFiltered, originalImage);
psnrMedian = psnr(medianFiltered, originalImage);
ssimMedian = ssim(medianFiltered, originalImage);

% Calculate metrics for the Gaussian filter
mseGaussian = immse(gaussianFiltered, originalImage);
psnrGaussian = psnr(gaussianFiltered, originalImage);
ssimGaussian = ssim(gaussianFiltered, originalImage);

% Create a complete results table
Method = ["Noisy Image";
    "Mean Filter";
    "Median Filter";
    "Gaussian Filter";
    "Wiener Filter";
    "AI (DnCNN)"];

MSE = [mseNoisy;
    mseMean;
    mseMedian;
    mseGaussian;
    mseTraditional;
    mseAI];

PSNR = [psnrNoisy;
    psnrMean;
    psnrMedian;
    psnrGaussian;
    psnrTraditional;
    psnrAI];

SSIM = [ssimNoisy;
    ssimMean;
    ssimMedian;
    ssimGaussian;
    ssimTraditional;
    ssimAI];

% Create and display the results table
results = table(Method, MSE, PSNR, SSIM);

fprintf('\n--- Complete Filter Comparison ---\n');
disp(results);

%% 7) Graphical Comparison of Image Quality Metrics

% Short names for the graphs
filterNames = categorical(["Noisy", "Mean", "Median", ...
    "Gaussian", "Wiener", "DnCNN"]);

% Preserve the original order
filterNames = reordercats(filterNames, ...
    ["Noisy", "Mean", "Median", "Gaussian", ...
    "Wiener", "DnCNN"]);

% Create comparison figure
figure('Name', 'Image Quality Metrics', ...
    'Color', 'white', ...
    'Position', [100 100 1300 450]);

% MSE comparison
subplot(1, 3, 1);
bar(filterNames, MSE);
title('MSE Comparison');
ylabel('Mean Square Error');
grid on;
xtickangle(30);

% PSNR comparison
subplot(1, 3, 2);
bar(filterNames, PSNR);
title('PSNR Comparison');
ylabel('PSNR (dB)');
grid on;
xtickangle(30);

% SSIM comparison
subplot(1, 3, 3);
bar(filterNames, SSIM);
title('SSIM Comparison');
ylabel('SSIM');
ylim([0 1]);
grid on;
xtickangle(30);

sgtitle('Traditional vs AI Filter Performance');
%% 8) Save Images, Figures and Results

% Save original and noisy images
imwrite(originalImage, 'original_image.png');
imwrite(noisyImage, 'noisy_image.png');

% Save filtered images
imwrite(meanFiltered, 'mean_filtered.png');
imwrite(medianFiltered, 'median_filtered.png');
imwrite(gaussianFiltered, 'gaussian_filtered.png');
imwrite(traditionalFiltered, 'wiener_filtered.png');
imwrite(aiFiltered, 'dncnn_filtered.png');

% Save comparison figures
saveas(figure(1), 'wiener_vs_dncnn.png');
saveas(figure(2), 'complete_filter_comparison.png');
saveas(figure(3), 'quality_metrics_comparison.png');

% Save numerical results as a CSV file
writetable(results, 'filter_results.csv');

% Confirmation message
fprintf('\n--- All Results Saved Successfully ---\n');
disp('Images, comparison figures and CSV file saved.');