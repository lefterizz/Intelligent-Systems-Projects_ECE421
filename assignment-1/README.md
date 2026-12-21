# Assignment 1 – Optimization in MATLAB

## Overview

Three implementations covering solver setup, quadratic optimization, and iterative minimization.

| File | What it does | Requirements |
| --- | --- | --- |
| [exercise2.m](exercise2.m) | Builds a model, solves it through Gurobi, and reads the solver result. | Gurobi MATLAB interface. |
| [exercise3.m](exercise3.m) | Loads course data and solves quadratic programs with `quadprog`. | Optimization Toolbox and `Data/DataEx3.mat`. |
| [exercise5.m](exercise5.m) | Compares fixed-step gradient descent, backtracking line search, and Newton iterations; plots convergence. | MATLAB; no external data. |

## Run

Set the MATLAB working folder to this directory. Run each file independently or call `exercise5` for the convergence comparison. Use the original course data for Exercise 3 and adjust its Windows-style path on other platforms.
