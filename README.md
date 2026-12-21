# ECE421 – Intelligent Systems

## Overview

MATLAB coursework for Intelligent Systems at the University of Cyprus, Fall 2026. This repository documents the coding exercises rather than the written math questions.

## Coding Exercises

| Exercise | Implementation |
| --- | --- |
| [Assignment 1, Exercise 2](assignment-1/exercise2.m) | Builds a model in MATLAB, solves it with Gurobi, and reports the result. |
| [Assignment 1, Exercise 3](assignment-1/exercise3.m) | Uses `quadprog` for quadratic optimization with course data. |
| [Assignment 1, Exercise 5](assignment-1/exercise5.m) | Compares fixed-step gradient descent, backtracking line search, and Newton iterations; plots convergence. |
| [Assignment 2, Exercise 2](assignment-2/exercise2.m) | Compares MATLAB `kmeans` with a custom implementation, uses an elbow plot to select cluster count, and tests a feature transformation on concentric data. |

## Run Requirements

Run each script in MATLAB from its assignment folder. Assignment 1 exercise 2 needs the Gurobi MATLAB interface. Exercise 3 needs Optimization Toolbox and `Data/DataEx3.mat`; its input path uses Windows-style separators. Exercise 5 defines the `exercise5` function and does not load external data. Assignment 2 exercise 2 needs Statistics and Machine Learning Toolbox and the two course datasets `kmeans_data.mat` and `kmeans_data_hard.mat` in its working folder.

## Repository Structure

`assignment-1/` contains three MATLAB files; `assignment-2/` contains the clustering exercise. Reports, course datasets, and submission archives are excluded.
