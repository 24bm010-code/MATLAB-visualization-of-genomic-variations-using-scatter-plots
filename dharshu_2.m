clc;
clear;
close all;
%% Step 1: Generate Synthetic Genomic Variation Data
numPoints = 200;              % Number of genomic variants
numChromosomes = 5;           % Total chromosomes
chromosome = randi([1 numChromosomes], numPoints, 1);
position = randi([1000 100000], numPoints, 1);  % Base pair position
variation_freq = rand(numPoints,1);             % Variation frequency (0–1)
%% Step 2: Create Scatter Plot
figure;
scatter(position, chromosome, 70, variation_freq, 'filled');
colormap(jet);          % Color map
colorbar;               % Show color scale
caxis([0 1]);           % Set color range
xlabel('Genomic Position (Base Pairs)');
ylabel('Chromosome Number');
title('Genomic Variations Visualization Using Scatter Plot');
grid on;
set(gca, 'FontSize', 12);
%% Step 3: Highlight High Variation Regions (>0.8)
hold on;
highVar = variation_freq > 0.8;
scatter(position(highVar), chromosome(highVar), ...
        120, 'red', 'filled');
legend('Genomic Variants', 'High Variation (>0.8)', ...
       'Location', 'best');
%% Step 4: Improve Appearance
set(gcf, 'Color', 'white');
box on;