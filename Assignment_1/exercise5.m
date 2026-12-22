
function exercise5()
% Runs gradient descent and Newton experiments and produces three figures.

    clc;
    close all;

    % Initial point and optimal solution calculated in part b
    initialPoint = [0.5; 0.2; 0.0];
    optimalPoint = [1/9 - log(3)/6; log(3)/6 - 1/9; -log(3)/2];
    optimalValue = 2/9 + log(3)/3;
    divergenceThreshold = 1e12;

    fprintf('Confirmation for part b\n');
    fprintf('Optimal point: [%.10f, %.10f, %.10f]^T\n', optimalPoint);
    fprintf('Optimal value: %.12f\n\n', optimalValue);


    % Part d: Gradient descent with fixed step sizes
    gdSteps = [0.01, 0.1, 1.0];
    gdRuns = cell(1, numel(gdSteps));

    fprintf('Part d: gradient descent, tolerance 1e-3\n');

    % Run gradient descent for each step size
    for i = 1:numel(gdSteps)
        gdRuns{i} = runFixedMethod('gradient', initialPoint, gdSteps(i), ...
            1e-3, 10000, optimalValue, divergenceThreshold);
        printResult('Gradient', gdSteps(i), gdRuns{i});
    end

    % Plot the convergence results
    figure('Name', 'Exercise 5d: Fixed step gradient descent', 'Color', 'w');

    subplot(1, 2, 1);
    semilogy(0:gdRuns{1}.iterations, positiveGap(gdRuns{1}.gaps), ...
        'LineWidth', 1.8);
    grid on;
    xlabel('Iteration k');
    ylabel('f(x^{(k)}) - f(x^*) (log scale)');
    title('Gradient descent, alpha = 0.01');

    % Compare the larger step sizes
    subplot(1, 2, 2);
    hold on;
    for i = 2:numel(gdSteps)
        semilogy(0:gdRuns{i}.iterations, positiveGap(gdRuns{i}.gaps), ...
            'LineWidth', 1.6, 'DisplayName', sprintf('alpha = %g', gdSteps(i)));
    end
    hold off;
    grid on;
    xlabel('Iteration k');
    ylabel('f(x^{(k)}) - f(x^*) (log scale)');
    title('Oversized steps diverge');
    legend('Location', 'best');
    saveas(gcf, 'exercise5_fixedstep.png');


    % Part e: Gradient descent with backtracking line search
    % The step size is calculated at each iteration

    fprintf('\nPart e: Gradient descent with backtracking, tolerance 1e-9\n');

    % Use beta = 0.5 and gamma = 0.1
    printedRun = runBacktracking(initialPoint, 1e-9, 100000, optimalValue, ...
        0.5, 0.1, +1);

    printResult('Backtracking (assignment condition)', NaN, printedRun);

    figure('Name', 'Exercise 5e: Backtracking', 'Color', 'w');

    % Plot the error using a logarithmic y axis
    semilogy(0:printedRun.iterations, positiveGap(printedRun.gaps), ...
        'Color', [0.8500 0.3250 0.0980], 'LineWidth', 1.8);

    grid on;
    xlabel('Iteration k');
    ylabel('f(x^{(k)}) - f(x^*) (log scale)');
    title('Gradient Descent with Backtracking (\beta = 0.5, \gamma = 0.1)');

    saveas(gcf, 'exercise5_backtracking.png');


    % Part f: Newton's method with four fixed step sizes
    newtonSteps = [2, 1, 0.1, 0.01];
    newtonRuns = cell(1, numel(newtonSteps));

    fprintf('\nPart (f): Newton, tolerance 1e-9\n');

    for i = 1:numel(newtonSteps)

        % Limit alpha = 2 to 24 iterations to show nonconvergence
        if newtonSteps(i) == 2
            maxIterations = 24;
        else
            maxIterations = 100000;
        end

        newtonRuns{i} = runFixedMethod('newton', initialPoint, newtonSteps(i), ...
            1e-9, maxIterations, optimalValue, divergenceThreshold);

        if newtonSteps(i) == 2
            newtonRuns{i}.status = 'not convergent (analytical lower bound 0.49)';
        end

        printResult('Newton', newtonSteps(i), newtonRuns{i});
    end

    % Plot the nonconvergent case separately
    figure('Name', 'Exercise 5f: Newton method', 'Color', 'w');

    subplot(1, 2, 1);
    semilogy(0:newtonRuns{1}.iterations, positiveGap(newtonRuns{1}.gaps), ...
        'LineWidth', 1.8);
    grid on;
    xlabel('Iteration k');
    ylabel('f(x^{(k)}) - f(x^*) (log scale)');
    title('Newton, alpha = 2: nonconvergence');

    % Compare the three convergent step sizes
    subplot(1, 2, 2);
    hold on;
    for i = 2:numel(newtonSteps)
        semilogy(0:newtonRuns{i}.iterations, positiveGap(newtonRuns{i}.gaps), ...
            'LineWidth', 1.6, 'DisplayName', sprintf('alpha = %g', newtonSteps(i)));
    end
    hold off;
    grid on;
    xlabel('Iteration k');
    ylabel('f(x^{(k)}) - f(x^*) (log scale)');
    title('Newton: comparison of convergent steps');
    legend('Location', 'northeast');
    saveas(gcf, 'exercise5_newton.png');

    fprintf('\nAll three plots have been saved as PNG files.\n');
end


% Calculate the objective function f(x)
function value = objective(point)
    sumTerm = point(1) + point(2);
    coupledTerm = 3*point(2) + point(3);
    value = sumTerm^2 + coupledTerm^2 + exp(2*point(3)) + 2*point(2);
end


% Calculate the gradient of f(x)
function gradient = objectiveGradient(point)
    sumTerm = point(1) + point(2);
    coupledTerm = 3*point(2) + point(3);
    gradient = [2*sumTerm; ...
                2*sumTerm + 6*coupledTerm + 2; ...
                2*coupledTerm + 2*exp(2*point(3))];
end


% Calculate the Hessian matrix of f(x)
function hessian = objectiveHessian(point)
    hessian = [2, 2, 0; ...
               2, 20, 6; ...
               0, 6, 2 + 4*exp(2*point(3))];
end


% Run gradient descent or Newton's method with a fixed step size
function result = runFixedMethod(method, initialPoint, stepSize, tolerance, maxIterations, optimalValue, divergenceThreshold)

    point = initialPoint;
    gaps = objective(point) - optimalValue;
    status = 'iteration limit reached';

    for iteration = 1:maxIterations

        % Stop when the required accuracy is reached
        if gaps(end) <= tolerance && gaps(end) >= -1e-11
            status = 'converged';
            break;
        end

        % Stop if the error becomes too large
        if ~isfinite(gaps(end)) || gaps(end) > divergenceThreshold
            status = 'diverged';
            break;
        end

        gradient = objectiveGradient(point);

        if any(~isfinite(gradient))
            status = 'diverged';
            break;
        end

        % Newton uses the Hessian, while gradient descent uses the gradient
        if strcmp(method, 'newton')
            direction = objectiveHessian(point) \ gradient;
        else
            direction = gradient;
        end

        % Update the point and store the new error
        point = point - stepSize*direction;
        gaps(end+1) = objective(point) - optimalValue; %#ok<AGROW>
    end

    if gaps(end) <= tolerance && gaps(end) >= -1e-11
        status = 'converged';
    elseif ~isfinite(gaps(end)) || gaps(end) > divergenceThreshold
        status = 'diverged';
    end

    result = struct('status', status, 'iterations', numel(gaps)-1, ...
                    'gaps', gaps, 'point', point);
end


% Gradient descent with backtracking line search
function result = runBacktracking(initialPoint, tolerance, maxIterations, ...
                                  optimalValue, beta, gamma, rhsSign)

    point = initialPoint;
    gaps = objective(point) - optimalValue;
    stepHistory = [];
    status = 'iteration limit reached';

    for iteration = 1:maxIterations

        if gaps(end) <= tolerance && gaps(end) >= -1e-11
            status = 'converged';
            break;
        end

        gradient = objectiveGradient(point);
        direction = gradient;

        % Start each iteration with alpha = 1
        stepSize = 1.0;
        currentValue = objective(point);
        slope = gradient.'*direction;

        % Reduce alpha until the backtracking condition is satisfied
        while objective(point - stepSize*direction) > ...
                currentValue + rhsSign*gamma*stepSize*slope

            stepSize = beta*stepSize;

            if stepSize < eps
                error('Backtracking could not find an acceptable step.');
            end
        end

        % Update the point and save the step size and error
        point = point - stepSize*direction;
        stepHistory(end+1) = stepSize; %#ok<AGROW>
        gaps(end+1) = objective(point) - optimalValue; %#ok<AGROW>
    end

    if gaps(end) <= tolerance && gaps(end) >= -1e-11
        status = 'converged';
    end

    result = struct('status', status, 'iterations', numel(gaps)-1, ...
                    'gaps', gaps, 'point', point, 'steps', stepHistory);
end


% Keep error values positive for logarithmic plots
function values = positiveGap(gaps)
    values = max(gaps, realmin);
end


% Display the results in the command window
function printResult(method, stepSize, result)
    if isnan(stepSize)
        fprintf('%s: %s, k = %d, final gap = %.3e\n', method, ...
            result.status, result.iterations, result.gaps(end));
    else
        fprintf('%s (alpha = %g): %s, k = %d, final gap = %.3e\n', ...
            method, stepSize, result.status, result.iterations, result.gaps(end));
    end
end
