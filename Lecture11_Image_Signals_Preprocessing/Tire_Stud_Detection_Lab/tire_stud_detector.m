
%% Tire Stud Detection
% Course: Mathematical Algorithms (DSP)
% Objective: Detect metal studs and classify tires

clear;
clc;
close all;

% Input image files
imageFiles = {'studded_tire.jpeg', 'summer_tire.jpg'};

for i = 1:numel(imageFiles)

    %% 1) Read and Resize Images

    % Read the original image
    I_original = imread(imageFiles{i});

    % Resize the image to 50% of its original size
    I = imresize(I_original, 0.5);

    % Display original and resized images
    figure;

    subplot(1,2,1);
    imshow(I_original);
    title('Original Image');

    subplot(1,2,2);
    imshow(I);
    title('Resized Image');

    % Display image information
    fprintf('\nImage: %s\n', imageFiles{i});

    fprintf('Original size: %d x %d\n', ...
        size(I_original,1), size(I_original,2));

    fprintf('Resized size: %d x %d\n', ...
        size(I,1), size(I,2));

    %% 2) Convert to Grayscale

    % Check whether the image is RGB
    if size(I, 3) == 3
        Igray = rgb2gray(I);
    else
        Igray = I;
    end

    % Convert pixel intensities to the range [0, 1]
    Igray = im2double(Igray);

    % Display resized and grayscale images
    figure;

    subplot(1,2,1);
    imshow(I);
    title('Resized Image');

    subplot(1,2,2);
    imshow(Igray);
    title('Grayscale Image');

    % Display intensity information
    fprintf('Minimum intensity: %.3f\n', min(Igray(:)));
    fprintf('Maximum intensity: %.3f\n', max(Igray(:)));
    fprintf('Mean intensity: %.3f\n', mean(Igray(:)));

    %% 3) Create Tire Mask

    % Set threshold for dark tire regions
    tireThreshold = 0.5;

    % Create initial binary mask
    tireMask = Igray < tireThreshold;

    % Remove small unwanted objects
    tireMask = bwareaopen(tireMask, 100);

    % Keep the largest connected region
    tireMask = bwareafilt(tireMask, 1);

    % Fill holes inside the tire region
    tireMask = imfill(tireMask, 'holes');

    % Calculate tire area
    tireArea = nnz(tireMask);

    % Display grayscale image and tire mask
    figure;

    subplot(1,2,1);
    imshow(Igray);
    title('Grayscale Image');

    subplot(1,2,2);
    imshow(tireMask);
    title('Tire Mask');

    % Display tire area
    fprintf('Tire area: %d pixels\n', tireArea);


    %% 4) Detect Candidate Studs

    % Set brightness threshold for potential metal studs
    brightThreshold = 0.7;

    % Detect bright pixels inside the tire mask
    cand = (Igray > brightThreshold) & tireMask;

    % Display grayscale image and candidate mask
    figure;

    subplot(1,3,1);
    imshow(Igray);
    title('Grayscale Image');

    subplot(1,3,2);
    imshow(tireMask);
    title('Tire Mask');

    subplot(1,3,3);
    imshow(cand);
    title('Candidate Studs');

    % Count candidate pixels
    candidatePixels = nnz(cand);

    fprintf('Candidate pixels: %d\n', candidatePixels);


    %% 5) Morphological Cleaning

    % Save the original candidate mask for comparison
    cand_original = cand;

    % Remove small connected regions
    cand = bwareaopen(cand, 3);

    % Close small gaps in candidate regions
    se = strel('disk', 1);
    cand = imclose(cand, se);

    % Fill holes inside candidate regions
    cand = imfill(cand, 'holes');

    % Restrict candidates to the tire area
    cand = cand & tireMask;

    % Display results before and after cleaning
    figure;

    subplot(1,2,1);
    imshow(cand_original);
    title('Original Candidate Mask');

    subplot(1,2,2);
    imshow(cand);
    title('Cleaned Candidate Mask');

    % Display candidate pixel counts
    fprintf('Candidate pixels before cleaning: %d\n', ...
        nnz(cand_original));

    fprintf('Candidate pixels after cleaning: %d\n', ...
        nnz(cand));


    %% 6) Connected-Component Analysis

    % Identify connected components
    CC = bwconncomp(cand, 8);

    % Measure geometric properties
    stats = regionprops(CC, ...
        'Area', 'Perimeter', 'Eccentricity', 'Centroid');

    % Count connected components
    numCandidates = CC.NumObjects;

    % Create a labeled image
    L = labelmatrix(CC);

    % Convert labels into a colored image
    RGB = label2rgb(L, 'jet', 'k', 'shuffle');

    % Display connected components
    figure;

    subplot(1,2,1);
    imshow(cand);
    title('Cleaned Candidate Mask');

    subplot(1,2,2);
    imshow(RGB);
    title('Connected Components');

    % Display the number of candidate objects
    fprintf('Connected components: %d\n', numCandidates);
    

    %% 7) Filter and Count Metal Studs

    % Initialize final stud mask and counter
    studMask = false(size(cand));
    studCount = 0;

    % Set geometric filtering limits
    minA = 4;
    maxA = 120;
    minCirc = 0.6;
    maxEcc = 0.85;

    % Analyze each connected component
    for k = 1:numel(stats)

        A = stats(k).Area;
        P = stats(k).Perimeter;
        E = stats(k).Eccentricity;

        % Avoid division by zero
        if P <= 0
            continue;
        end

        % Calculate circularity
        C = (4 * pi * A) / P^2;

        % Check size and shape requirements
        if A >= minA && A <= maxA && ...
                C >= minCirc && E <= maxEcc

            % Add accepted component to final mask
            studMask(CC.PixelIdxList{k}) = true;

            % Increase stud counter
            studCount = studCount + 1;

        end
    end

    % Display results
    figure;

    subplot(1,2,1);
    imshow(cand);
    title('All Candidate Objects');

    subplot(1,2,2);
    imshow(studMask);
    title(sprintf('Detected Studs: %d', studCount));

    % Display detection statistics
    fprintf('Total candidates: %d\n', numCandidates);
    fprintf('Accepted studs: %d\n', studCount);
    fprintf('Rejected candidates: %d\n', ...
        numCandidates - studCount);


    %% 8) Tire Classification

    % Set the minimum decision threshold
    studThreshold = 10;

    % Calculate stud density
    if tireArea > 0
        studDensity = studCount / tireArea;
    else
        studDensity = 0;
        warning('No tire region detected.');
    end

    % Classify the tire based on stud count
    isStudded = (studCount > studThreshold);

    if isStudded
        classification = 'STUDDED TIRE';
    else
        classification = 'NON-STUDDED TIRE';
    end

    % Display classification results
    fprintf('\n--- Classification Results ---\n');
    fprintf('Image: %s\n', imageFiles{i});
    fprintf('Detected studs: %d\n', studCount);
    fprintf('Tire area: %d pixels\n', tireArea);
    fprintf('Stud density: %.6f\n', studDensity);
    fprintf('Classification: %s\n', classification);
    fprintf('------------------------------\n');


    %% 9) Final Visualization

    figure('Name', imageFiles{i}, 'NumberTitle', 'off');

    % Display input image
    subplot(1,3,1);
    imshow(I);
    title(sprintf('Input: %s', imageFiles{i}), ...
        'Interpreter', 'none');

    % Display candidate stud mask
    subplot(1,3,2);
    imshow(cand);
    title('Candidate Studs (Binary)');

    % Display final detection result
    subplot(1,3,3);
    imshow(I);
    hold on;

    % Highlight detected stud boundaries
    if studCount > 0
        visboundaries(studMask, ...
            'Color', 'g', 'LineWidth', 0.7);
    end

    % Display classification and stud count
    title(sprintf('%s (studs: %d)', ...
        classification, studCount));

    hold off;

    % Main figure title
    sgtitle('Automatic Tire Stud Detection');

    

end
