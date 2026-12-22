% Exercise 2
% Team 1

clear;
clc;
close all;

load('kmeans_data.mat');
x = data;
load('kmeans_data_hard.mat');
xhard = data;

% i - Elbow method
sse = zeros(10, 1);
for k = 1:10
    rng(1000 + k);
    [~, ~, sumd] = kmeans(x, k, 'Replicates', 30, 'MaxIter', 10000);
    totalSquaredError = sum(sumd);
    sse(k) = totalSquaredError;
end

figure;
plot(1:10, sse, 'o-', 'LineWidth', 1.5);
xlabel('Number of clusters');
ylabel('Sum of squared errors');
grid on;

% ii - Our k-means implementation, with k = 5
rng(42);
[labels, centres, iterations, sseValue] = myKmeans(x, 5);
figure;
scatter(x(:,1), x(:,2), 20, labels, 'filled');
hold on;
plot(centres(:,1), centres(:,2), 'kx', 'MarkerSize', 12, 'LineWidth', 2);
xlabel('Feature 1');
ylabel('Feature 2');
grid on;
hold off;
axis equal;
disp('Part ii');
disp('Iterations');
disp(iterations);
disp('Squared error');
disp(sseValue);

% iii - Difficult data, with k = 4
rng(42);
[labels, centres, iterations, sseValue] = myKmeans(xhard, 4);
figure;
scatter(xhard(:,1), xhard(:,2), 20, labels, 'filled');
hold on;
plot(centres(:,1), centres(:,2), 'kx', 'MarkerSize', 12, 'LineWidth', 2);
xlabel('Feature 1');
ylabel('Feature 2');
grid on;
hold off;
axis equal;
disp('Part iii');
disp('Iterations');
disp(iterations);
disp('Squared error');
disp(sseValue);

% iv - Two features based on the distance from the origin
x1 = xhard(:,1);
x2 = xhard(:,2);
squaredX1 = x1.^2;
squaredX2 = x2.^2;
squaredRadius = squaredX1 + squaredX2;
r = sqrt(squaredRadius);
rSquared = r.^2;
z = [r, rSquared];

% v - Apply k-means to the transformed data
rng(42);
[labels, centres, iterations, sseValue] = myKmeans(z, 4);
figure;
scatter(z(:,1), z(:,2), 20, labels, 'filled');
hold on;
plot(centres(:,1), centres(:,2), 'kx', 'MarkerSize', 12, 'LineWidth', 2);
xlabel('Feature 1');
ylabel('Feature 2');
grid on;
hold off;
disp('Part v');
disp('Iterations');
disp(iterations);
disp('Squared error');
disp(sseValue);

figure;
scatter(xhard(:,1), xhard(:,2), 20, labels, 'filled');
xlabel('x1');
ylabel('x2');
axis equal;
grid on;

% vi - Repeat with ten different initializations
results = zeros(10, 3);
for seed = 1:10
    rng(seed);
    [labels, centres, iterations, sseValue] = myKmeans(z, 4);
    results(seed,1) = seed;
    results(seed,2) = iterations;
    results(seed,3) = sseValue;
end

% Columns: seed, iterations, squared error
disp(results);

function [labels, centres, iterations, sseValue] = myKmeans(x, k)
    numberOfPoints = size(x, 1);
    tolerance = 1e-4;
    maximumIterations = 10000;

    % Choose k different points as the initial centres
    initialRows = randperm(numberOfPoints, k);
    centres = zeros(k, 2);
    for j = 1:k
        row = initialRows(j);
        centres(j,1) = x(row,1);
        centres(j,2) = x(row,2);
    end

    labels = zeros(numberOfPoints, 1);

    for iterations = 1:maximumIterations
        % Find the nearest centre for each point
        for n = 1:numberOfPoints
            distances = zeros(1, k);

            for j = 1:k
                difference1 = x(n,1) - centres(j,1);
                difference2 = x(n,2) - centres(j,2);
                squaredDifference1 = difference1^2;
                squaredDifference2 = difference2^2;
                distances(j) = squaredDifference1 + squaredDifference2;
            end

            [minimumDistance, nearestCentre] = min(distances);
            labels(n) = nearestCentre;
        end

        % Move each centre to the mean of its assigned points
        oldCentres = centres;
        for j = 1:k
            belongsToCluster = labels == j;
            clusterPoints = x(belongsToCluster, :);
            numberInCluster = size(clusterPoints, 1);

            if numberInCluster > 0
                firstCoordinates = clusterPoints(:,1);
                secondCoordinates = clusterPoints(:,2);
                centres(j,1) = mean(firstCoordinates);
                centres(j,2) = mean(secondCoordinates);
            end
            % If the cluster is empty, keep its previous centre
        end

        % Calculate how far each centre moved
        movement = zeros(k, 1);
        for j = 1:k
            change1 = centres(j,1) - oldCentres(j,1);
            change2 = centres(j,2) - oldCentres(j,2);
            squaredMovement = change1^2 + change2^2;
            movement(j) = sqrt(squaredMovement);
        end

        largestMovement = max(movement);
        if largestMovement < tolerance
            break;
        end
    end

    if largestMovement >= tolerance
        error('K-means did not converge within 10000 iterations.');
    end

    % Calculate the squared error for each point
    squaredErrors = zeros(numberOfPoints, 1);
    for n = 1:numberOfPoints
        clusterNumber = labels(n);
        difference1 = x(n,1) - centres(clusterNumber,1);
        difference2 = x(n,2) - centres(clusterNumber,2);
        squaredErrors(n) = difference1^2 + difference2^2;
    end

    sseValue = sum(squaredErrors);
end
