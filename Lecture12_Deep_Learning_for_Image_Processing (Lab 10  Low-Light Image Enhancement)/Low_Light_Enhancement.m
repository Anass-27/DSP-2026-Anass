%% Lab 10 - Low-Light Image Enhancement
% Using a pretrained SID model
% Comparison between baseline and improved enhancement

clear; clc; close all;

%% 1) Download pretrained network

dataDir = fullfile(tempdir, "Sony2025");

if ~exist(dataDir, "dir")
    mkdir(dataDir);
end

modelFile = fullfile(dataDir, ...
    "trainedLowLightCameraPipelineNet.mat");

if ~isfile(modelFile)

    fprintf("Downloading pretrained low-light model...\n");

    modelURL = "https://ssd.mathworks.com/supportfiles/" + ...
        "vision/data/trainedLowLightCameraPipelineDlnetwork.zip";

    zipFile = fullfile(dataDir, ...
        "trainedLowLightCameraPipelineDlnetwork.zip");

    websave(zipFile, modelURL);

    unzip(zipFile, dataDir);

    fprintf("Download complete. Model saved in:\n%s\n", dataDir);

end

%% 2) Load pretrained network

load(modelFile, "netTrained");

%% 3) Read input image

I = imread("Example_03.png");

% Convert grayscale image to RGB if necessary
if size(I, 3) == 1
    I = repmat(I, 1, 1, 3);
end

% Resize and convert to single precision
I = im2single(imresize(I, [512 512]));

%% 4) Define experimental parameters

% Original parameter and improved parameter
darkFactors = [0.03, 1.0];

experimentNames = ["baseline", "improved"];

% Keep the same noise variance for both experiments
noiseVariance = 0.002;

%% 5) Run both experiments

for k = 1:length(darkFactors)

    % Use the same random seed for a fair comparison
    rng(42);

    darkFactor = darkFactors(k);

    fprintf("\nRunning %s experiment...\n", experimentNames(k));
    fprintf("Dark factor: %.2f\n", darkFactor);

    %% 6) Simulate dark and noisy image

    I_dark = I * darkFactor;

    I_dark_noisy = imnoise(I_dark, ...
        "gaussian", 0, noiseVariance);

    %% 7) Build four-channel fake RAW input

    I_gray = rgb2gray(I_dark_noisy);

    rawFake = repmat(I_gray, 1, 1, 4);

    %% 8) Convert to dlarray

    input = dlarray(rawFake, "SSCB");

    % Use GPU if available
    if canUseGPU
        input = gpuArray(input);
    end

    %% 9) Run pretrained network

    out = predict(netTrained, input);

    %% 10) Convert output to MATLAB image

    out = gather(extractdata(out));

    out = squeeze(out);

    out = im2uint8(out);

    %% 11) Display experimental results

    fig = figure( ...
        'Name', char(experimentNames(k)), ...
        'Color', 'white', ...
        'Position', [100 100 1200 450]);

    subplot(1,3,1);
    imshow(I);
    title("Original image");

    subplot(1,3,2);
    imshow(I_dark_noisy);
    title("Dark and noisy image");

    subplot(1,3,3);
    imshow(out);
    title("Enhanced image");

    sgtitle(experimentNames(k) + ...
        " - Dark factor = " + string(darkFactor));

    %% 12) Save experimental results

    outputFile = "enhanced_" + experimentNames(k) + ".png";

    comparisonFile = experimentNames(k) + "_comparison.png";

    imwrite(out, outputFile);

    drawnow;

    saveas(fig, comparisonFile);

    fprintf("Enhanced image saved: %s\n", outputFile);

    fprintf("Comparison saved: %s\n", comparisonFile);

    fprintf("%s experiment completed.\n", experimentNames(k));

end

%% 13) Final comparison

baseline = imread("enhanced_baseline.png");

improved = imread("enhanced_improved.png");

figFinal = figure( ...
    'Name', 'Final comparison', ...
    'Color', 'white', ...
    'Position', [100 100 1200 450]);

subplot(1,3,1);
imshow(I);
title("Original image");

subplot(1,3,2);
imshow(baseline);
title("Baseline: darkFactor = 0.03");

subplot(1,3,3);
imshow(improved);
title("Improved: darkFactor = 1.0");

sgtitle("Low-Light Image Enhancement Comparison");

drawnow;

saveas(figFinal, "final_comparison.png");

%% 14) Verify saved results

if isequal(baseline, improved)

    warning("Baseline and improved images are identical.");

else

    disp("Verification passed: baseline and improved images differ.");

end

disp("Both experiments completed successfully.");
disp("All results have been saved.");