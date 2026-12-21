# ECE421 – Intelligent Systems

## Overview

MATLAB coursework for Intelligent Systems at the University of Cyprus, Fall 2026. This repository documents the implemented coding exercises rather than the written math questions.

## Coding Exercises

| Assignment | Exercise | Implementation |
| --- | --- | --- |
| 1 | 2 | Builds an optimization model, calls Gurobi from MATLAB, and reports the solver result. |
| 1 | 3 | Uses `quadprog` to solve quadratic optimization problems using course-provided data. |
| 1 | 5 | Compares fixed-step gradient descent, backtracking line search, and Newton iterations; plots convergence. |
| 2 | 2 | Compares MATLAB `kmeans` with a custom implementation, uses an elbow plot to select cluster count, and tests a feature transformation on concentric data. |

## Run Requirements

Use MATLAB and run each script from its exercise folder. Assignment 1 exercise 2 needs the Gurobi MATLAB interface; exercise 3 needs Optimization Toolbox and `Data/DataEx3.mat`. Assignment 2 exercise 2 needs Statistics and Machine Learning Toolbox and the two course datasets `kmeans_data.mat` and `kmeans_data_hard.mat`. Assignment 1 exercise 5 defines the `exercise5` function and does not load external data.

## Repository Structure

Source upload is pending. Exercises will be grouped by assignment so scripts with the same name stay separate. Reports, course datasets, and submission archives are excluded.
