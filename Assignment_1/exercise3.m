% Exercise 3
% Team 1

% A

load(fullfile(fileparts(mfilename('fullpath')), 'Data', 'DataEx3.mat'));

x = [ones(length(xj), 1), xj', xj'.^2, exp(xj')];
y = yj';

h = x' * x;
f = -x' * y;

options = optimoptions('quadprog', 'Display', 'off');

a = quadprog(h, f, [], [], [], [], [], [], [], options);

disp('Coefficients');
disp(a);

% B

yn = yj_noise';

hn = x' * x;
fn = -x' * yn;

an = quadprog(hn, fn, [], [], [], [], [], [], [], options);

disp('Noisy Coefficients');
disp(an);

x_fit = linspace(min(xj), max(xj), 100);
y_fit = an(1) + an(2)*x_fit + an(3)*(x_fit.^2) + an(4)*exp(x_fit);

figure;
scatter(xj, yn, 'red', 'filled');
hold on;
plot(x_fit, y_fit, 'b-', 'LineWidth', 2);
title ('Part b Plot');
xlabel('x');
ylabel('y');
legend('Noisy data', 'Best fit function', 'Location', 'best');
grid on;
hold off;

% C

breakpoints = [-2, -1, 0, 1, 2];
segments = numel(breakpoints) - 1;

xData = xj(:);
yData = yn(:);

segmentCoefficients = cell(segments, 1);

H = zeros(3 * segments);
f = zeros(3 * segments, 1);

for k = 1:segments
    mask = xData >= breakpoints(k) & xData <= breakpoints(k + 1);
    segmentX = xData(mask);
    segmentY = yData(mask);

    Xk = [segmentX.^2, segmentX, ones(numel(segmentX), 1)];
    idx = 3*k-2:3*k;

    H(idx, idx) = Xk' * Xk;
    f(idx) = -Xk' * segmentY;
end

Aeq = zeros(2 * (segments - 1), 3 * segments);
beq = zeros(2 * (segments - 1), 1);

for k = 1:segments - 1
    t = breakpoints(k + 1);
    row = 2*k - 1;

    left = 3*k-2:3*k;
    right = 3*(k+1)-2:3*(k+1);

    value = [t^2, t, 1];
    derivative = [2*t, 1, 0];

    Aeq(row, left) = value;
    Aeq(row, right) = -value;

    Aeq(row + 1, left) = derivative;
    Aeq(row + 1, right) = -derivative;
end

coefficients = quadprog(H, f, [], [], Aeq, beq, [], [], [], options);

for k = 1:segments
    segmentCoefficients{k} = coefficients(3*k-2:3*k);
end

for k = 1:segments
    mask = xData >= breakpoints(k) & xData <= breakpoints(k + 1);
    segmentX = xData(mask);
    segmentY = yData(mask);

    x_segmentFit = linspace(breakpoints(k), breakpoints(k + 1), 100);
    y_segmentFit = polyval(segmentCoefficients{k}.', x_segmentFit);

    figure;
    scatter(segmentX, segmentY, 'red', 'filled');
    hold on;
    plot(x_segmentFit, y_segmentFit, 'b-', 'LineWidth', 2);
    title(sprintf('Segment %d', k));
    xlabel('x');
    ylabel('y');
    grid on;
    hold off;
end

figure;
hold on;
scatter(xData, yData, 'red', 'filled');

for k = 1:segments
    x_segmentFit = linspace(breakpoints(k), breakpoints(k + 1), 100);
    y_segmentFit = polyval(segmentCoefficients{k}.', x_segmentFit);
    plot(x_segmentFit, y_segmentFit, 'b-', 'LineWidth', 2);
end

title('Combined Segments');
xlabel('x');
ylabel('y');
legend('Noisy data', 'Segment fits', 'Location', 'best');
grid on;
hold off;
