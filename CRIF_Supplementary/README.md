# CRIF Reproducibility Reports

This directory contains the rendered HTML reports accompanying
the revised manuscript:

**Cumulative Relative Importance Factor: Mathematical Foundations,
Multiscale Dominance, and Statistical Inference for Ranked Distributions.**

## Numerical experiments

| Report | Description |
|---|---|
| [Experiment 1](01_powerlaw_asymptotics.html) | Power-law CRIF asymptotics |
| [Experiment 2](02_multiscale_limit.html) | Proportional-rank multiscale convergence |
| [Experiment 3](03_reconstruction.html) | Distribution reconstruction and numerical stability |
| [Experiment 4](04_sampling_uncertainty.html) | Sampling uncertainty and statistical inference |
| [Experiment 5](05_robustness.html) | Robustness under model misspecification |

## Empirical applications

| Report | Description |
|---|---|
| [Application 1](06_CRIF_Scopus_case_study_BOTH.html) | Social resilience keywords |
| [Application 2](07_CRIF_babynames_case_study.html) | US baby names |

## Viewing the reports

The HTML reports provide the computational procedures,
numerical results, and graphical outputs associated with
the numerical experiments and empirical applications.

For proper rendering, download the HTML files and open
them in a web browser.

## Reproducibility

The seven reports were successfully generated on
December 23, 2026, using R version 4.6.1 under Windows 11 x64.

The corresponding R Markdown source files are available in
`experiments/` and `empirical/`.

To regenerate the complete collection of reports, execute
the following command from the repository root:

    source("run_all.R")

The generated figures and numerical results are stored in
`figures/` and `outputs/`, respectively.

Detailed software and package versions are recorded in
`outputs/sessionInfo.txt`.
