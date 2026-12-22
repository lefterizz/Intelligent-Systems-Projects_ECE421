# Assignment 02 – K-Means Clustering

This folder contains **Exercise 2** of **Assignment 02** for **ECE 421 – Intelligent Systems**.

---

## Problem

The first dataset contains compact groups of points. The second contains four concentric rings. Points on opposite sides of a ring belong together, even though each may be closer to a point on another ring. Can we recover the rings with the same k-means algorithm by changing the features?

---

## Implementation

[exercise2.m](exercise2.m) runs the experiment in six parts.

1. **Choose the cluster count.** Run MATLAB’s `kmeans` on [kmeans_data.mat](kmeans_data.mat) for 1 through 10 clusters, using 30 replicates per count. Plot the sum of squared errors (SSE) and look for the elbow.
2. **Implement k-means.** Run the local `myKmeans` function with five clusters and plot the points and final centres.
3. **Test the original coordinates.** Apply the same function to [kmeans_data_hard.mat](kmeans_data_hard.mat) with four clusters. Nearest-centre boundaries split the rings into sections.
4. **Change the features.** Compute the radius $r = \sqrt{x_1^2 + x_2^2}$ and represent each point by $(r, r^2)$. Points at the same radius now coincide regardless of their angle.
5. **Check the labels.** Cluster the transformed points and display the labels in both coordinate systems. The original coordinates show whether a colour follows an entire ring.
6. **Repeat the experiment.** Run the transformed case with seeds 1 through 10 and record the iterations and SSE for each run.

The custom implementation selects distinct data rows as initial centres, assigns each point to its closest centre and updates each centre to the mean of its assigned points. Empty clusters keep their previous centre. The algorithm stops when the largest centre movement falls below 0.0001 and raises an error if it fails to converge within 10,000 iterations.

---

## Results

The transformed data still admits several local minima. Five of the ten initializations reached the lowest observed SSE.

| Seeds | Final SSE |
| --- | ---: |
| 1, 2, 5, 7, 9 | 96.1685 |
| 6, 8 | 577.6902 |
| 4 | 577.7864 |
| 3, 10 | 588.7415 |

The initial demonstration uses seed 42 and finishes at 588.7415. Repeating the experiment reveals a much better solution. Compare SSE within the same feature space because squaring the radius changes the distance scale.

---

## Running the Exercise

Open `Assignment_2` in MATLAB with Statistics and Machine Learning Toolbox installed. Save any workspace variables and figures you need before running the script, which clears the workspace and closes open figures.

```matlab
exercise2
```

The script generates five figures and prints the iteration counts and squared errors. The last table in the Command Window has three columns in order of seed, iterations and SSE.
