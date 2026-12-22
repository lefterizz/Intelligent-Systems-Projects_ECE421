# Assignment 01 – Mathematical Optimization

This folder contains the MATLAB exercises for **Assignment 01** of **ECE 421 – Intelligent Systems**.

---

## Exercise 2 – Minimum-Cost Diet

How cheaply can we meet daily nutritional requirements if fractional servings are allowed?

[exercise2.m](exercise2.m) assigns one continuous variable to each food and restricts each serving to the interval [0.25, 2]. The objective is the total cost in euros. Six linear inequalities set lower and upper limits on protein and carbohydrates, a maximum fat intake and a minimum calorie intake.

The script passes the sparse constraint matrix to Gurobi and prints the cost and serving quantities. The minimum costs approximately **€5.25**. The variables appear in the following order.

| Bread | Milk | Cheese | Potato | Fish | Yogurt |
| --- | --- | --- | --- | --- | --- |
| 2.00 | 0.25 | 1.32 | 2.00 | 0.25 | 0.95 |

The displayed quantities are rounded. Use the full solution in `xopt` to check the constraints.

---

## Exercise 3 – Curve Fitting

[exercise3.m](exercise3.m) loads [DataEx3.mat](Data/DataEx3.mat) and fits the model

$$
f(x) = a_0 + a_1 x + a_2 x^2 + a_3 e^x.
$$

Although the curve is nonlinear in $x$, the unknown coefficients enter linearly. The script constructs a design matrix with one column per basis function and minimizes the sum of squared residuals using `quadprog`.

| Measurements | $a_0$ | $a_1$ | $a_2$ | $a_3$ |
| --- | ---: | ---: | ---: | ---: |
| Clean | 2 | 0 | −1 | 2 |
| Noisy | 1.6594 | −0.5507 | −1.2380 | 2.3507 |

The final part fits four quadratics over the intervals defined by −2, −1, 0, 1 and 2. At each interior breakpoint, two equality constraints make adjacent curves agree in both value and slope. The last figure shows how the four segments join.

---

## Exercise 5 – Gradient Descent and Newton’s Method

[exercise5.m](exercise5.m) starts each run at $(0.5, 0.2, 0)$ and minimizes

$$
f(x) = (x_1 + x_2)^2 + (3x_2 + x_3)^2 + e^{2x_3} + 2x_2.
$$

The plots track the gap between the current objective and the analytical minimum, approximately 0.588426. The step size changes the outcome considerably.

| Method | Step size | Gap tolerance | Result |
| --- | --- | --- | --- |
| Gradient descent | 0.01 | 1e-3 | 254 iterations |
| Gradient descent | 0.1 and 1 | 1e-3 | Both diverged |
| Gradient descent with backtracking | Adaptive | 1e-9 | 97 iterations |
| Newton | 0.01, 0.1 and 1 | 1e-9 | 1,067, 102 and 4 iterations respectively |
| Newton | 2 | 1e-9 | Failed to converge, stopped after 24 iterations |

Backtracking reached a tighter tolerance in fewer iterations than the successful fixed gradient step. Newton’s method with a full step took four iterations, each requiring a linear system solve.

---

## Running the Exercises

Set the MATLAB current folder to `Assignment_1`. Run each command separately.

| Command | Requirements | Output |
| --- | --- | --- |
| `exercise2` | Licensed Gurobi with its MATLAB interface on the path | Cost and six serving quantities |
| `exercise3` | Optimization Toolbox | Two coefficient vectors and six figures |
| `exercise5` | Base MATLAB | Convergence summaries and three PNG files |

Running `exercise5` closes open figures and replaces `exercise5_fixedstep.png`, `exercise5_backtracking.png` and `exercise5_newton.png` in the current folder.
