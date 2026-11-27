# Notes

On re-running the analysis code for the paper, we made the following fixes and clarifications. They do not alter the conclusions of the paper (https://doi.org/10.1017/s136898002500059x).

## Pseudocode

The pseudocode does not precisely match the implementation. The final lines on the pseudocode detail an approach in which PAM uses the aggregated dissimilarities as distances between countries; the implementation instead used the dissimilarity-space, in which each country is represented by its row of the matrix (its dissimilarity profile).

### Algorithm 1 as implemented

```text
Algorithm 1: MTSclust (as implemented)

Inputs: multivariate time series for N items; K, the target number of clusters
Output: cluster assignments for the N items

Initialise an N × N matrix D of zeros.
For each time-series variable:
    a. standardise the variable (z-score across all items and time points);
    b. calculate the N × N time-series dissimilarity matrix (e.g. CORT or EUCL);
    c. add it to D (equal weights).
Represent each item by its dissimilarity profile, the corresponding row of D.
Cluster the N profiles into K groups with PAM, using Euclidean distance between profiles.
```

## Updated Figure 3E (Population aged 11-14)

Four values were previously not plotted.

<img src="results/figures/Figure3E.png" alt="Updated Figure 3E: median sugar-sweetened beverage intake by cluster, population aged 11-14" width="560">

## Updated Figure 3F (Population aged 80-84)

Previously this was the same as 3E.

<img src="results/figures/Figure3F.png" alt="Updated Figure 3F: median sugar-sweetened beverage intake by cluster, population aged 80-84" width="560">

## Other notes

- MTSclust in Table 1 and Figure 4 used EUCL distance, not CORT; Figures 2 and 3 used CORT, as stated.
- Table 1 reports one run per variable, averaged over the five variables, not the median of 1000 repeats as stated; the 1000 refers to the tuning stage and the reference values.
- DTWclust used a fixed seed. Taking instead the median over 1000 seeds for each variable, DTWclust's mean accuracy is 70.3% (ARI 0.319) for low vs mid vs high (reported as 58.0%, ARI 0.224; MTSclust 71.5%, ARI 0.381), 70.9% for low vs increasing (reported as 78.7%; MTSclust 69.1%), and unchanged for low vs high. Overall, the two algorithms performed similarly.
- The ARI for MTSclust in the low vs increasing test should read 0.130, not 0.146. This arose because an external package returns the absolute value of the ARI, so a negative ARI for one of the five variables was reported as positive.
- The description of the Table 1 timings which reads “in the two-class test, it took on average 0·37 s, 3·88 times longer than DTWclust” should read “in the low v. high income test, it took on average 0·155 s, 3·88 times longer than DTWclust”.
- In the Results, the line “Cluster IDs 4 and 6 in the respective classifications are identical” should read “almost identical” (Djibouti, listed among the members of these groups, is in cluster 4 of the K = 4 classification only).
- In the Discussion, the line “with the exception of Belgium, Czechia and Hungary” should read “with the exception of Czechia and Hungary”.
- Regarding countries’ income imputation, where 1990 was missing, the 1995 value was used, not 1991 as stated.
- Throughout, the nutritional deficiency variable refers to the proportion of all-cause DALYs attributable to nutritional deficiencies.
