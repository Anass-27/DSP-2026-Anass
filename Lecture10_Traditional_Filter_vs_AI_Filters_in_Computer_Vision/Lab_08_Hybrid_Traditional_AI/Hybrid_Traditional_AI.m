%% Lab 8: Hybrid Traditional + AI Pipeline
% Traditional: K-Means color segmentation + morphology
% AI: Pre-trained SqueezeNet CNN classification
%
% Required:
% Image Processing Toolbox
% Deep Learning Toolbox
% SqueezeNet Network Add-on

close all;
clear;
clc;

%% Section 1: Load Image and AI Network

imageFile = 'peppers.png';
targetImage = imread(imageFile);

% Ensure the image has three RGB channels
if size(targetImage, 3) == 1
    targetImage = repmat(targetImage, 1, 1, 3);
end

disp('Loading pre-trained AI network (SqueezeNet)...');

net = squeezenet;

disp('Network loaded.');

inputSize = net.Layers(1).InputSize(1:2);

% Create results figure
fig = figure('Name', 'Hybrid Pipeline Images', ...
    'Position', [100 100 1200 700], ...
    'Color', 'white');

subplot(2,3,1);
imshow(targetImage);
title('Original Image');

%% Section 2: Traditional Method
% K-Means color segmentation and morphological preprocessing

disp('Applying traditional color segmentation (K-Means)...');

% Convert RGB image to L*a*b* color space
imgLab = rgb2lab(targetImage);

% Extract color channels
ab = im2single(imgLab(:,:,2:3));

% Reproducible clustering
rng(1);

% Divide image into two color clusters
pixelLabels = imsegkmeans(ab, 2);

% Automatically select the more saturated cluster
hsvImage = rgb2hsv(targetImage);
sat = hsvImage(:,:,2);

sat1 = mean(sat(pixelLabels == 1));
sat2 = mean(sat(pixelLabels == 2));

if sat1 > sat2
    selectedCluster = 1;
else
    selectedCluster = 2;
end

mask = pixelLabels == selectedCluster;

% Improve the segmentation mask using morphology
mask = imopen(mask, strel('disk',3));
mask = imclose(mask, strel('disk',5));
mask = imfill(mask, 'holes');
mask = bwareaopen(mask,500);

% Apply the mask to the original image
isolatedObject = targetImage;

isolatedObject(repmat(~mask,1,1,3)) = 0;

% Display segmentation results
subplot(2,3,2);
imshow(mask);
title('Traditional Mask (K-Means)');

subplot(2,3,3);
imshow(isolatedObject);
title('Isolated Object');

%% Section 3: AI Method
% Compare AI-only classification with hybrid classification

disp('Running AI classification...');

% Resize images to match SqueezeNet input dimensions
resizedOriginal = imresize(targetImage,inputSize);
resizedObject = imresize(isolatedObject,inputSize);

% Classify both images
[predOrig,probOrig] = classify(net,resizedOriginal);
[predHyb,probHyb] = classify(net,resizedObject);

% Classification confidence
confOrig = double(max(probOrig))*100;
confHyb = double(max(probHyb))*100;

% Top three predictions
[sortedOrig,idxOrig] = sort(probOrig(:),'descend');
[sortedHyb,idxHyb] = sort(probHyb(:),'descend');

classNames = net.Layers(end).Classes;

%% Section 4: Results Analysis

% AI-only classification
subplot(2,3,4);
imshow(resizedOriginal);

title(sprintf('AI Only: %s (%.1f%%)', ...
    char(predOrig),confOrig), ...
    'Interpreter','none');

% Hybrid classification
subplot(2,3,5);
imshow(resizedObject);

title(sprintf('Hybrid: %s (%.1f%%)', ...
    char(predHyb),confHyb), ...
    'Interpreter','none');

% Segmentation mask overlay
subplot(2,3,6);

imshow(labeloverlay(targetImage,mask, ...
    'Transparency',0.6));

title('Mask Overlay on Original');

sgtitle('Lab 8 - Hybrid Traditional + AI Pipeline');

% Calculate mask coverage
coverage = 100*nnz(mask)/numel(mask);

% Expected class for peppers.png
expectedClass = 'bell pepper';

correctOrig = strcmpi(char(predOrig),expectedClass);
correctHyb = strcmpi(char(predHyb),expectedClass);

% Display results in Command Window
fprintf('\n====================================\n');
fprintf('LAB 8 - HYBRID PIPELINE RESULTS\n');
fprintf('====================================\n');

fprintf('Image: %s\n',imageFile);
fprintf('Expected class: %s\n',expectedClass);
fprintf('Selected cluster: %d\n',selectedCluster);
fprintf('Mask coverage: %.2f%%\n',coverage);

fprintf('\n--- AI ONLY ---\n');

fprintf('Predicted class: %s\n',char(predOrig));
fprintf('Confidence: %.2f%%\n',confOrig);

fprintf('\nTop 3 predictions:\n');

for k = 1:3

    fprintf('%d. %-25s %.2f%%\n', ...
        k, ...
        char(classNames(idxOrig(k))), ...
        double(sortedOrig(k))*100);

end

fprintf('\n--- HYBRID TRADITIONAL + AI ---\n');

fprintf('Predicted class: %s\n',char(predHyb));
fprintf('Confidence: %.2f%%\n',confHyb);

fprintf('\nTop 3 predictions:\n');

for k = 1:3

    fprintf('%d. %-25s %.2f%%\n', ...
        k, ...
        char(classNames(idxHyb(k))), ...
        double(sortedHyb(k))*100);

end

%% Compare classification results

fprintf('\n--- COMPARISON ---\n');

fprintf('AI-only confidence: %.2f%%\n',confOrig);
fprintf('Hybrid confidence: %.2f%%\n',confHyb);

fprintf('Confidence difference: %+.2f percentage points\n', ...
    confHyb-confOrig);

if correctOrig
    fprintf('AI-only classification: CORRECT\n');
else
    fprintf('AI-only classification: INCORRECT\n');
end

if correctHyb
    fprintf('Hybrid classification: CORRECT\n');
else
    fprintf('Hybrid classification: INCORRECT\n');
end

if predOrig == predHyb

    fprintf('Both methods predicted the same class.\n');

else

    fprintf('The methods predicted different classes.\n');
    fprintf('Confidence scores refer to different classes.\n');

end

if correctOrig && ~correctHyb

    fprintf('Result: AI-only classification performed better.\n');

elseif ~correctOrig && correctHyb

    fprintf('Result: Hybrid classification performed better.\n');

elseif correctOrig && correctHyb

    fprintf('Result: Both methods classified the image correctly.\n');

else

    fprintf('Result: Neither method predicted the expected class.\n');

end

%% Save the complete results figure

drawnow;

outputFile = fullfile(pwd,'lab8_results.png');

try

    % Remove the previous image before saving
    if isfile(outputFile)
        delete(outputFile);
    end

    % Export the complete figure
    exportgraphics(fig,outputFile,'Resolution',150);

    % Check that the saved image is readable
    imread(outputFile);

    fprintf('\nFigure saved and verified successfully.\n');
    fprintf('File: lab8_results.png\n');

catch ME

    fprintf('\nImage export failed: %s\n',ME.message);
    fprintf('Take a screenshot of the displayed figure instead.\n');

end

fprintf('\n====================================\n');
fprintf('LAB 8 COMPLETED\n');
fprintf('====================================\n');