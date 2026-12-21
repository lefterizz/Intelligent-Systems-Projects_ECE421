# Assignment 1 – Optimization in MATLAB

## Overview

Three implementations covering solver setup, quadratic optimization, and iterative minimization.

| File | What it does | Requirements |
| --- | --- | --- |
| [exercise2.m](exercise2.m) | Builds a model, solves it through Gurobi, and reads the solver result. | Installed and licensed Gurobi with the MATLAB interface on the MATLAB path. |
| [exercise3.m](exercise3.m) | Loads course data and solves quadratic programs with `quadprog`. | Optimization Toolbox. The original [DataEx3.mat](Data/DataEx3.mat) is included. |
| [exercise5.m](exercise5.m) | Compares fixed-step gradient descent, backtracking line search, and Newton iterations; plots convergence. | MATLAB; no external data. |

## Run

Open this folder in MATLAB. Run `exercise2` or `exercise3` as separate scripts, or call `exercise5` for the convergence comparison.
