# ECE 421 – Intelligent Systems

This repository contains the MATLAB programming assignments completed for **ECE 421 – Intelligent Systems** at the University of Cyprus in Fall 2026.

The first assignment covers mathematical optimization, from finding the cheapest diet that meets a set of nutritional requirements to comparing how quickly different methods converge. The second explores why k-means struggles with concentric rings and how a change of coordinates can separate them.

---

## Course Overview

The course covers mathematical optimization, supervised and unsupervised learning, reinforcement learning and biologically inspired optimization. The four exercises included here focus on optimization and unsupervised learning.

---

## Topics Covered

- Linear programming with continuous decision variables
- Least-squares regression and piecewise quadratic fitting
- Gradient descent, backtracking line search and Newton’s method
- K-means clustering, feature selection and sensitivity to initialization

---

## Assignments

| Assignment | Exercise | Problem | MATLAB requirements |
| --- | --- | --- | --- |
| [01 – Optimization](Assignment_1/) | [2](Assignment_1/exercise2.m) | Minimize the cost of a daily diet | Gurobi MATLAB interface and license |
| [01 – Optimization](Assignment_1/) | [3](Assignment_1/exercise3.m) | Fit curves to clean and noisy measurements | Optimization Toolbox |
| [01 – Optimization](Assignment_1/) | [5](Assignment_1/exercise5.m) | Compare convergence for different methods and step sizes | Base MATLAB |
| [02 – K-Means Clustering](Assignment_2/) | [2](Assignment_2/exercise2.m) | Recover clusters in two datasets, including concentric rings | Statistics and Machine Learning Toolbox |

---

## Repository Structure

Each assignment folder contains the MATLAB source, any required datasets and a README explaining the problem, implementation and results. The exercise numbers follow the original handouts.

---

## Running the Exercises

Start MATLAB in the repository root. To run the convergence comparison and then the clustering experiment, enter the following commands in the Command Window.

```matlab
cd Assignment_1
exercise5
cd ../Assignment_2
exercise2
```

Both assignments have a script named `exercise2.m`. The current folder determines which one runs. See [Assignment 01](Assignment_1/README.md) and [Assignment 02](Assignment_2/README.md) for individual commands and expected output.

---

## Notes

These exercises were completed as part of Team 1. This repository serves as an academic archive for educational use. It excludes course handouts, team reports and submission archives.
