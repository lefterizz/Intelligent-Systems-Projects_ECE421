% Exercise 2
% Team 1

% objective function: min z = 0.5x1 + 0.7x2 + 1.5x3 + 0.2x4 + 3x5 + x6
model.obj(1:6) = [0.5, 0.7, 1.5, 0.2, 3, 1];
model.modelsense = 'min';

% constraint 1: 8x1 + 13x2 + 24x3 + 2x4 + 60x5 + 24x6 >= 40 
model.A(1,:) = [8, 13, 24, 2, 60, 24];
model.rhs(1,1) = 40;
model.sense(1) = '>';

% constraint 2: 8x1 + 13x2 + 24x3 + 2x4 + 60x5 + 24x6 <= 120
model.A(2,:) = [8, 13, 24, 2, 60, 24];
model.rhs(2,1) = 120;
model.sense(2) = '<'; 

% constraint 3: 3x1 + 2x2 + 25x3 + 3.2x4 + 7x5 + 11x6 <= 80
model.A(3,:) = [3, 2, 25, 3.2, 7, 11];
model.rhs(3,1) = 80;
model.sense(3) = '<';

% constraint 4: 50x1 + 6.5x2 + 2x3 + 18.6x4 + 0x5 + 9x6 <= 300
model.A(4,:) = [50, 6.5, 2, 18.6, 0, 9];
model.rhs(4,1) = 300;
model.sense(4) = '<';

% constraint 5: 50x1 + 6.5x2 + 2x3 + 18.6x4 + 0x5 + 9x6 >= 150
model.A(5,:) = [50, 6.5, 2, 18.6, 0, 9];
model.rhs(5,1) = 150;
model.sense(5) = '>';

% constraint 6: 271x1 + 80x2 + 356x3 + 88x4 + 300x5 + 230x6 >= 1500
model.A(6,:) = [271, 80, 356, 88, 300, 230];
model.rhs(6,1) = 1500;
model.sense(6) = '>';

% 0.25 <= xi <= 2
model.lb(1:6)=0.25;
model.ub(1:6)=2;
model.A = sparse(model.A);
% indicate that the variables are continuous
model.vtype(1:6)= 'c';

f = model.obj(:);

params.outputflag = 0;

result = gurobi(model, params);

if isfield(result, 'x')
    xopt = result.x;
    fval = result.objval;

    fprintf('Optimal solution found.\n');
    fprintf('Objective value: %.2f\n', fval);

    for i = 1:numel(xopt)
        fprintf('x%d = %.2f\n', i, xopt(i));
    end
else
    fprintf('Gurobi did not return a solution.\n');
    if isfield(result, 'status')
        fprintf('Status: %s\n', result.status);
    end
end
