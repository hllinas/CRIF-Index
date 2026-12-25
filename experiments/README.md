# CRIF Numerical Experiments

This directory contains the five reproducible numerical
experiments accompanying the revised manuscript:

**Cumulative Relative Importance Factor: Mathematical Foundations,
Multiscale Dominance, and Statistical Inference for Ranked Distributions.**

## Experiment 1: Power-Law CRIF Asymptotics

File: `01_powerlaw_asymptotics.Rmd`

Evaluates exact CRIF profiles and the finite-rank accuracy
of leading-order asymptotic approximations across different
power-law exponents.

## Experiment 2: Proportional-Rank Multiscale Convergence

File: `02_multiscale_limit.Rmd`

Investigates convergence toward the theoretical multiscale
dominance function and illustrates its behavior across
different relative rank scales and power-law exponents.

## Experiment 3: Distribution Reconstruction and Stability

File: `03_reconstruction.Rmd`

Evaluates the algebraic reconstruction of ranked probability
distributions from their first-rank CRIF profiles and examines
reconstruction stability under numerical perturbations.

## Experiment 4: Sampling Uncertainty and Statistical Inference

File: `04_sampling_uncertainty.Rmd`

Investigates finite-sample estimation accuracy, empirical bias,
root mean squared error (RMSE), and confidence interval coverage
using the delta method and parametric bootstrap.

The analysis considers both first-rank CRIF profiles and
general contiguous rank blocks.

## Experiment 5: Robustness under Model Misspecification

File: `05_robustness.Rmd`

Examines the behavior of CRIF estimation and uncertainty
quantification when the underlying ranked distribution
departs from the assumed power-law model.

## Computational reproduction

All five numerical experiments can be reproduced by executing
the following command from the repository root:

    source("run_all.R")

The generated materials are organized as follows:

- `../figures/`: Publication-quality PDF and PNG figures.
- `../outputs/`: Numerical results and simulation objects.
- `../reports/`: Rendered HTML reports.
- `../CRIF_Supplementary/`: Supplementary materials.

The reproducibility workflow was executed using
R version 4.6.1 under Windows 11 x64.

Detailed package versions and system information are recorded
in `../outputs/sessionInfo.txt`.
