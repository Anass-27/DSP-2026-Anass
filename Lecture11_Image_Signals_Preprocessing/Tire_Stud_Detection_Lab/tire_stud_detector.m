
%% Tire Stud Detection
% Course: Mathematical Algorithms (DSP)
% Objective: Detect metal studs and classify tires
% using image preprocessing and connected-component analysis.

clear;
clc;
close all;

%% Input files and detection parameters

imageFiles = {'studded_tire.jpeg', 'summer_tire.jpg'};

% Image preprocessing parameters
resizeFactor = 0.5;
tireThreshold = 0.5;
brightThreshold = 0.7;

% Geometric filtering parameters
minA = 4;
maxA = 120;
minCirc = 0.6;
maxEcc = 0.85;

% Classification threshold
studThreshold = 10;

% Create folder for exported results
outputFolder = 'results';

if ~exist(outputFolder, 'dir')
    mkdir(outputFolder);
end

% Store results for final summary
studCounts = zeros(numel(imageFiles), 1);
candidateCounts = zeros(numel(imageFiles), 1);
tireAreas = zeros(numel(imageFiles), 1);
studDensities = zeros(numel(imageFiles), 1);
classifications = strings(numel(imageFiles), 1);

%% Process both tire images

for i = 1:numel(imageFiles)

    fprintf('\n====================================\n');
    fprintf('Processing: %s\n', imageFiles{i});
    fprintf('====================================\n');

    %% 1) Read and resize image

    % Check that the input image exists
    if ~isfile(imageFiles{i})
        error('Image not found: %s', imageFiles{i});
    end

    % Read original image
    I_original = imread(imageFiles{i});

    % Resize image to reduce computational requirements
    I = imresize(I_original, resizeFactor);

    fprintf('Original size: %d x %d\n', ...
        size(I_original, 1), size(I_original, 2));

    fprintf('Resized size: %d x %d\n', ...
        size(I, 1), size(I, 2));

    %% 2) Convert to grayscale

    if size(I, 3) == 3
        Igray = rgb2gray(I);
    else
        Igray = I;
    end

    % Normalize intensity values between 0 and 1
    Igray = im2double(Igray);

    fprintf('Minimum intensity: %.3f\n', min(Igray(:)));
    fprintf('Maximum intensity: %.3f\n', max(Igray(:)));
    fprintf('Mean intensity: %.3f\n', mean(Igray(:)));

    %% 3) Create tire mask

    % Separate dark tire from bright background
    tireMask = Igray < tireThreshold;

    % Remove small unwanted regions
    tireMask = bwareaopen(tireMask, 100);

    % Close small gaps in the tire region
    tireMask = imclose(tireMask, strel('disk', 3, 0));

    % Keep the largest connected region
    tireMask = bwareafilt(tireMask, 1);

    % Fill holes to include bright studs inside the tire
    tireMask = imfill(tireMask, 'holes');

    % Calculate tire area
    tireArea = nnz(tireMask);

    fprintf('Tire area: %d pixels\n', tireArea);

    %% 4) Detect candidate studs

    % Select bright pixels inside the tire mask
    cand = (Igray > brightThreshold) & tireMask;

    % Store candidate mask before cleaning
    cand_original = cand;

    fprintf('Candidate pixels before cleaning: %d\n', ...
        nnz(cand_original));

    %% 5) Morphological cleaning

    % Remove small isolated noise regions
    cand = bwareaopen(cand, 3);

    % Close small gaps in candidate regions
    se = strel('disk', 1, 0);
    cand = imclose(cand, se);

    % Fill holes inside candidate regions
    cand = imfill(cand, 'holes');

    % Keep candidates inside the tire region
    cand = cand & tireMask;

    fprintf('Candidate pixels after cleaning: %d\n', ...
        nnz(cand));

    %% 6) Connected-component analysis

    % Identify connected regions
    CC = bwconncomp(cand, 8);

    % Measure geometric properties
    stats = regionprops(CC, ...
        'Area', ...
        'Perimeter', ...
        'Eccentricity', ...
        'Centroid');

    numCandidates = CC.NumObjects;

    fprintf('Connected components: %d\n', numCandidates);

    %% 7) Filter and count metal studs

    % Initialize final detection mask
    studMask = false(size(cand));

    % Initialize stud counter
    studCount = 0;

    % Store accepted stud centers
    studCenters = zeros(0, 2);

    for k = 1:numel(stats)

        % Extract geometric properties
        A = stats(k).Area;
        P = stats(k).Perimeter;
        E = stats(k).Eccentricity;

        % Avoid division by zero
        if P <= 0
            continue;
        end

        % Calculate circularity
        C = (4 * pi * A) / P^2;

        % Check area, circularity and eccentricity
        if A >= minA && A <= maxA && ...
           C >= minCirc && E <= maxEcc

            % Add accepted component to final mask
            studMask(CC.PixelIdxList{k}) = true;

            % Store center coordinates
            studCenters(end+1, :) = stats(k).Centroid;

            % Increase stud counter
            studCount = studCount + 1;

        end
    end

    fprintf('Accepted studs: %d\n', studCount);
    fprintf('Rejected candidates: %d\n', ...
        numCandidates - studCount);

    %% 8) Tire classification

    if tireArea > 0

        % Calculate stud density
        studDensity = studCount / tireArea;

        % Classify based on detected stud count
        isStudded = studCount > studThreshold;

        if isStudded
            classification = 'STUDDED TIRE';
        else
            classification = 'NON-STUDDED TIRE';
        end

    else

        % Avoid incorrect classification if mask fails
        studDensity = NaN;
        isStudded = false;
        classification = 'DETECTION FAILED';

        warning('No tire region detected.');

    end

    fprintf('Stud density: %.6f\n', studDensity);
    fprintf('Classification: %s\n', classification);

    %% 9) Prepare images for visualization

    % Find the tire boundaries
    [rows, cols] = find(tireMask);

    % Crop unnecessary background for visualization only
    if ~isempty(rows)

        margin = 15;

        r1 = max(1, min(rows) - margin);
        r2 = min(size(Igray, 1), max(rows) + margin);

        c1 = max(1, min(cols) - margin);
        c2 = min(size(Igray, 2), max(cols) + margin);

    else

        r1 = 1;
        r2 = size(Igray, 1);
        c1 = 1;
        c2 = size(Igray, 2);

    end

    % Apply identical cropping to image and masks
    I_display = I(r1:r2, c1:c2, :);

    cand_display = cand(r1:r2, c1:c2);

    stud_display = studMask(r1:r2, c1:c2);

    %% 10) Final visualization

    fig = figure( ...
        'Name', imageFiles{i}, ...
        'NumberTitle', 'off', ...
        'Color', 'white', ...
        'Position', [100 100 1350 600]);

    % Create compact three-panel layout
    t = tiledlayout(fig, 1, 3, ...
        'TileSpacing', 'compact', ...
        'Padding', 'compact');

    % Panel 1: Input image
    nexttile;

    imshow(I_display);

    title({'Input Image', imageFiles{i}}, ...
        'Interpreter', 'none', ...
        'FontSize', 12);

    % Panel 2: Candidate mask
    nexttile;

    imshow(cand_display);

    title({'Candidate Studs', ...
        sprintf('Components: %d', numCandidates)}, ...
        'FontSize', 12);

    % Panel 3: Final detection result
    nexttile;

    imshow(I_display);
    hold on;

    if studCount > 0

        % Highlight detected stud boundaries
        visboundaries(stud_display, ...
            'Color', 'g', ...
            'LineWidth', 1);

        % Adjust center coordinates after cropping
        x = studCenters(:, 1) - c1 + 1;
        y = studCenters(:, 2) - r1 + 1;

        % Mark detected stud centers
        plot(x, y, 'go', ...
            'MarkerSize', 5, ...
            'LineWidth', 1);

    end

    title({classification, ...
        sprintf('Detected studs: %d', studCount)}, ...
        'FontSize', 12);

    hold off;

    % Main figure title
    title(t, 'Automatic Tire Stud Detection', ...
        'FontSize', 18, ...
        'FontWeight', 'bold');

    % Complete figure rendering before export
    drawnow;

    %% 11) Export and validate results

    %% 11) Save final detection results

    % Create output folder if needed
    if ~exist(outputFolder, 'dir')
        mkdir(outputFolder);
    end

    % Generate output filename
    [~, fileName, ~] = fileparts(imageFiles{i});

    outputFile = fullfile(outputFolder, ...
        [fileName '_result.png']);

    % Complete figure rendering
    drawnow;

    % Set figure export properties
    set(fig, 'Color', 'white');
    set(fig, 'PaperPositionMode', 'auto');
    set(fig, 'InvertHardcopy', 'off');

    % Save figure as PNG
    print(fig, outputFile, '-dpng', '-r150');

    % Verify that the saved image is readable
    savedImage = imread(outputFile);

    fprintf('Image saved successfully: %s\n', outputFile);

    fprintf('Saved image size: %d x %d pixels\n', ...
        size(savedImage, 1), size(savedImage, 2));

    %% 12) Store numerical results

    studCounts(i) = studCount;
    candidateCounts(i) = numCandidates;
    tireAreas(i) = tireArea;
    studDensities(i) = studDensity;
    classifications(i) = string(classification);

end

%% 13) Final results summary

resultsTable = table( ...
    string(imageFiles(:)), ...
    tireAreas, ...
    candidateCounts, ...
    studCounts, ...
    studDensities, ...
    classifications, ...
    'VariableNames', { ...
    'Image', ...
    'TireArea', ...
    'Candidates', ...
    'DetectedStuds', ...
    'StudDensity', ...
    'Classification'});

fprintf('\n====================================\n');
fprintf('FINAL TIRE CLASSIFICATION RESULTS\n');
fprintf('====================================\n');

disp(resultsTable);

% Save numerical results
writetable(resultsTable, ...
    fullfile(outputFolder, 'detection_summary.csv'));

fprintf('\nProcessing completed successfully.\n');
fprintf('Results saved in the results folder.\n');
