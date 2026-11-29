%% Lab 7 - Traditional vs AI Gaussian Filters
% Comparison of traditional and AI-based image denoising methods
% Evaluation using MSE, PSNR and SSIM

clear;
clc;
close all;

% Fixed random seed for reproducible results
rng(42);

%% 1) Load Image and Add Gaussian Noise

% Read the original image
originalImage = im2double(imread('cameraman.tif'));

% Gaussian noise standard deviation
noiseSigma = 0.04;

% Add Gaussian noise
noisyImage = imnoise(originalImage, ...
    'gaussian', 0, noiseSigma^2);

fprintf('Original image loaded successfully.\n');
fprintf('Gaussian noise added successfully.\n');

%% 2) Traditional Wiener Filter

% Adaptive Wiener filter using a 5x5 neighbourhood
traditionalFiltered = wiener2(noisyImage, ...
    [5 5], noiseSigma^2);

fprintf('Wiener filtering completed.\n');

%% 3) AI Filter - Pretrained DnCNN

% Load pretrained denoising network
net = denoisingNetwork('DnCNN');

% Apply AI-based denoising
aiFiltered = denoiseImage(noisyImage, net);

fprintf('DnCNN filtering completed.\n');

%% 4) Additional Traditional Filters

% Mean filter
meanKernel = fspecial('average', [5 5]);

meanFiltered = imfilter(noisyImage, ...
    meanKernel, 'replicate');

% Median filter
medianFiltered = medfilt2(noisyImage, ...
    [5 5], 'symmetric');

% Gaussian filter
gaussianFiltered = imgaussfilt(noisyImage, ...
    1, 'FilterSize', 5);

fprintf('Mean filtering completed.\n');
fprintf('Median filtering completed.\n');
fprintf('Gaussian filtering completed.\n');

%% 5) Quantitative Evaluation

% Noisy image
mseNoisy = immse(noisyImage, originalImage);
psnrNoisy = psnr(noisyImage, originalImage);
ssimNoisy = ssim(noisyImage, originalImage);

% Mean filter
mseMean = immse(meanFiltered, originalImage);
psnrMean = psnr(meanFiltered, originalImage);
ssimMean = ssim(meanFiltered, originalImage);

% Median filter
mseMedian = immse(medianFiltered, originalImage);
psnrMedian = psnr(medianFiltered, originalImage);
ssimMedian = ssim(medianFiltered, originalImage);

% Gaussian filter
mseGaussian = immse(gaussianFiltered, originalImage);
psnrGaussian = psnr(gaussianFiltered, originalImage);
ssimGaussian = ssim(gaussianFiltered, originalImage);

% Wiener filter
mseTraditional = immse(traditionalFiltered, originalImage);
psnrTraditional = psnr(traditionalFiltered, originalImage);
ssimTraditional = ssim(traditionalFiltered, originalImage);

% AI DnCNN filter
mseAI = immse(aiFiltered, originalImage);
psnrAI = psnr(aiFiltered, originalImage);
ssimAI = ssim(aiFiltered, originalImage);

%% 6) Display Numerical Results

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

% Create complete results table
Method = [
    "Noisy Image"
    "Mean Filter"
    "Median Filter"
    "Gaussian Filter"
    "Wiener Filter"
    "AI (DnCNN)"
];

MSE = [
    mseNoisy
    mseMean
    mseMedian
    mseGaussian
    mseTraditional
    mseAI
];

PSNR = [
    psnrNoisy
    psnrMean
    psnrMedian
    psnrGaussian
    psnrTraditional
    psnrAI
];

SSIM = [
    ssimNoisy
    ssimMean
    ssimMedian
    ssimGaussian
    ssimTraditional
    ssimAI
];

results = table(Method, MSE, PSNR, SSIM);

fprintf('\n--- Complete Filter Comparison ---\n');

disp(results);

%% 7) Save Individual Images and Numerical Results

imwrite(originalImage, 'original_image.png');
imwrite(noisyImage, 'noisy_image.png');

imwrite(meanFiltered, 'mean_filtered.png');
imwrite(medianFiltered, 'median_filtered.png');
imwrite(gaussianFiltered, 'gaussian_filtered.png');
imwrite(traditionalFiltered, 'wiener_filtered.png');
imwrite(aiFiltered, 'dncnn_filtered.png');

% Save results table as CSV
writetable(results, 'filter_results.csv');

fprintf('\nIndividual images and CSV file saved.\n');

%% 8) Create Wiener vs DnCNN Comparison

% Collect images
comparisonImages = {
    originalImage
    noisyImage
    traditionalFiltered
    aiFiltered
};

% Define labels
comparisonLabels = {
    'Original Image'
    'Noisy Image'
    'Wiener Filter'
    'AI (DnCNN) Filter'
};

% Create and save comparison directly as an image
createComparisonImage( ...
    comparisonImages, ...
    comparisonLabels, ...
    1, 4, ...
    'wiener_vs_dncnn.png');

fprintf('Saved: wiener_vs_dncnn.png\n');

%% 9) Create Complete Filter Comparison

% Collect all images
allImages = {
    originalImage
    noisyImage
    meanFiltered
    medianFiltered
    gaussianFiltered
    traditionalFiltered
    aiFiltered
};

% Define image labels
allLabels = {
    'Original Image'
    'Noisy Image'
    'Mean Filter'
    'Median Filter'
    'Gaussian Filter'
    'Wiener Filter'
    'AI (DnCNN) Filter'
};

% Create and save comparison directly as an image
createComparisonImage( ...
    allImages, ...
    allLabels, ...
    2, 4, ...
    'complete_filter_comparison.png');

fprintf('Saved: complete_filter_comparison.png\n');

%% 10) Create Image Quality Metrics Graphs

% Short names for graphs
filterNames = {
    'Noisy'
    'Mean'
    'Median'
    'Gaussian'
    'Wiener'
    'DnCNN'
};

% Create a dedicated invisible figure
figMetrics = figure( ...
    'Name', 'Image Quality Metrics', ...
    'Visible', 'off', ...
    'Color', 'white', ...
    'Position', [100 100 1300 450]);

% MSE graph
ax1 = subplot(1, 3, 1, 'Parent', figMetrics);

bar(ax1, 1:6, MSE);

set(ax1, ...
    'XTick', 1:6, ...
    'XTickLabel', filterNames);

title(ax1, 'MSE Comparison');
ylabel(ax1, 'Mean Square Error');
grid(ax1, 'on');
xtickangle(ax1, 30);

% PSNR graph
ax2 = subplot(1, 3, 2, 'Parent', figMetrics);

bar(ax2, 1:6, PSNR);

set(ax2, ...
    'XTick', 1:6, ...
    'XTickLabel', filterNames);

title(ax2, 'PSNR Comparison');
ylabel(ax2, 'PSNR (dB)');
grid(ax2, 'on');
xtickangle(ax2, 30);

% SSIM graph
ax3 = subplot(1, 3, 3, 'Parent', figMetrics);

bar(ax3, 1:6, SSIM);

set(ax3, ...
    'XTick', 1:6, ...
    'XTickLabel', filterNames);

title(ax3, 'SSIM Comparison');
ylabel(ax3, 'SSIM');

ylim(ax3, [0 1]);

grid(ax3, 'on');
xtickangle(ax3, 30);

sgtitle(figMetrics, ...
    'Traditional vs AI Filter Performance');

% Complete figure rendering
drawnow;

%% 11) Save Quality Metrics Graphs

graphFile = 'quality_metrics_comparison.png';

% Remove old graph to prevent false verification
if isfile(graphFile)
    delete(graphFile);
end

graphSaved = false;

% Method 1: Print invisible figure
try

    set(figMetrics, 'PaperPositionMode', 'auto');

    print(figMetrics, graphFile, ...
        '-dpng', '-r150');

    graphSaved = isValidImageFile(graphFile);

catch ME

    fprintf('Print method failed: %s\n', ME.message);

end

% Method 2: Exportgraphics
if ~graphSaved

    try

        if isgraphics(figMetrics)

            set(figMetrics, 'Visible', 'on');

            drawnow;
            pause(1);

            exportgraphics(figMetrics, graphFile, ...
                'Resolution', 150);

            graphSaved = isValidImageFile(graphFile);

        end

    catch ME

        fprintf('Export method failed: %s\n', ...
            ME.message);

    end

end

% Method 3: Capture the rendered figure
if ~graphSaved

    try

        if isgraphics(figMetrics)

            set(figMetrics, 'Visible', 'on');

            drawnow;
            pause(1);

            frame = getframe(figMetrics);

            imwrite(frame.cdata, graphFile);

            graphSaved = isValidImageFile(graphFile);

        end

    catch ME

        fprintf('Frame capture failed: %s\n', ...
            ME.message);

    end

end

% Report graph export status
if graphSaved

    fprintf('Saved: quality_metrics_comparison.png\n');

else

    warning(['Automatic graph export failed. ', ...
        'Capture the displayed graph manually.']);

end

%% 12) Display Final Results

% Display the saved Wiener vs DnCNN comparison
figure('Name', 'Gaussian Noise Denoising Comparison');

imshow(imread('wiener_vs_dncnn.png'));

% Display the complete filter comparison
figure('Name', 'Complete Filter Comparison');

imshow(imread('complete_filter_comparison.png'));

% Display saved metrics graph
if graphSaved

    if isgraphics(figMetrics)
        close(figMetrics);
    end

    figure('Name', 'Image Quality Metrics');

    imshow(imread(graphFile));

else

    % Keep the original graph visible for manual capture
    if isgraphics(figMetrics)
        set(figMetrics, 'Visible', 'on');
    end

end

%% 13) Identify Best Performing Filters

[bestMSE, mseIndex] = min(MSE);
[bestPSNR, psnrIndex] = max(PSNR);
[bestSSIM, ssimIndex] = max(SSIM);

fprintf('\n--- Best Performing Methods ---\n');

fprintf('Lowest MSE: %s (%.8f)\n', ...
    char(Method(mseIndex)), bestMSE);

fprintf('Highest PSNR: %s (%.4f dB)\n', ...
    char(Method(psnrIndex)), bestPSNR);

fprintf('Highest SSIM: %s (%.5f)\n', ...
    char(Method(ssimIndex)), bestSSIM);

%% 14) Verify Saved Files

requiredFiles = {
    'original_image.png'
    'noisy_image.png'
    'mean_filtered.png'
    'median_filtered.png'
    'gaussian_filtered.png'
    'wiener_filtered.png'
    'dncnn_filtered.png'
    'wiener_vs_dncnn.png'
    'complete_filter_comparison.png'
    'quality_metrics_comparison.png'
    'filter_results.csv'
};

allSaved = true;

fprintf('\n--- File Verification ---\n');

for k = 1:length(requiredFiles)

    fileName = requiredFiles{k};

    if endsWith(fileName, '.png')

        fileOK = isValidImageFile(fileName);

    else

        fileOK = isfile(fileName);

    end

    if fileOK

        fprintf('OK: %s\n', fileName);

    else

        fprintf('MISSING OR INVALID: %s\n', fileName);

        allSaved = false;

    end

end

%% 15) Final Confirmation

if allSaved

    fprintf('\n--- All Results Saved Successfully ---\n');

    fprintf('All 11 output files are available.\n');

else

    warning('Some output files require attention.');

end

fprintf('\nLab 7 experiment completed.\n');

%% Local Function 1: Create Comparison Image

function createComparisonImage(images, labels, ...
    numberOfRows, numberOfColumns, outputFile)

    % Layout parameters
    imageSize = 300;
    labelHeight = 45;
    gap = 15;

    tileWidth = imageSize + gap;
    tileHeight = imageSize + labelHeight + gap;

    % Create white RGB background
    comparison = uint8(255 * ones( ...
        numberOfRows * tileHeight, ...
        numberOfColumns * tileWidth, 3));

    % Insert each image and label
    for k = 1:length(images)

        % Resize image
        img = im2uint8(imresize(images{k}, ...
            [imageSize imageSize]));

        % Convert grayscale to RGB
        if size(img, 3) == 1

            img = repmat(img, [1 1 3]);

        end

        % Calculate tile position
        row = floor((k - 1) / numberOfColumns);
        col = mod(k - 1, numberOfColumns);

        y = row * tileHeight + labelHeight + 1;
        x = col * tileWidth + 1;

        % Insert image into comparison canvas
        comparison(y:y+imageSize-1, ...
            x:x+imageSize-1, :) = img;

        % Add image label
        comparison = insertText(comparison, ...
            [x + imageSize/2, y - labelHeight/2], ...
            labels{k}, ...
            'FontSize', 20, ...
            'TextColor', 'black', ...
            'BoxOpacity', 0, ...
            'AnchorPoint', 'Center');

    end

    % Save comparison directly
    imwrite(comparison, outputFile);

end

%% Local Function 2: Verify Image File

function valid = isValidImageFile(fileName)

    valid = false;

    if ~isfile(fileName)
        return;
    end

    try

        % Check whether MATLAB can read the image
        img = imread(fileName);

        valid = ~isempty(img);

    catch

        valid = false;

    end

end