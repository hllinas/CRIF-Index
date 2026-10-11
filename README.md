# Cumulative Relative Importance Factor (CRIF)

Reproducibility materials for the manuscript **Cumulative Relative Importance Factor: Mathematical Foundations, Multiscale Dominance, and Statistical Inference for Ranked Distributions**.

## Repository Contents

- `experiments/`: Four R Markdown numerical experiments covering power-law asymptotics, multiscale limits, distribution reconstruction, and sampling uncertainty.
- `empirical/`: R Markdown case study using previously published social resilience keyword data, together with documentation of data provenance.
- `figures/`: Publication figures in high-resolution PNG and vector PDF formats.
- `outputs/`: Numerical results and derived datasets, including CSV summaries and complete Monte Carlo simulation results.
- `reports/`: Rendered HTML reports for the numerical experiments and empirical application.
- `run_all.R`: Main script for reproducing all analyses.
- `LICENSE`: MIT license for the original software code.

## Reproducibility

The analyses were implemented using R and R Markdown.

Required packages include `rmarkdown`, `knitr`, `ggplot2`, `dplyr`, `tidyr`, `readr`, and `VGAM`.

To reproduce all analyses, open R or RStudio, set the working directory to the repository root, and execute:

```r
source("run_all.R")
```

This command renders the four numerical experiments and the empirical case study, generating the corresponding reports, figures, and numerical outputs.

### Reproducibility Status

The complete workflow was successfully executed from a clean R session on October 10, 2026.

The numerical outputs, figures, and reports were generated successfully. Independent verification of every reported numerical value against the final manuscript remains an additional validation step before public release.

## Empirical Data Provenance

The empirical application uses 18 keyword records corresponding to the nine leading author keywords and nine leading index keywords reported in:

Llinas et al. (2026). *Modeling Rank Distribution and the Relative Importance Factor Index in Discrete Power-Law Models: Application to Social Resilience Using the Scopus Database*. Mathematics, 14(6), 966.

https://doi.org/10.3390/math14060966

The file `empirical/crif_keyword_data.csv` contains the published keyword frequencies and rounded fitted RIF values used to calculate empirical and model-implied CRIF measures.

These data do not constitute the complete original Scopus database. CRIF values derived from rounded fitted RIF estimates are approximate, and the empirical comparison is descriptive rather than a formal goodness-of-fit assessment.

## License

The original software code is distributed under the MIT License. The licensing and provenance of empirical data derived from previously published materials should be considered separately.

## Citation

If you use the code, data, or numerical results
provided in this repository, please cite:

Llinas, H. (2026). *Cumulative Relative Importance
Factor (CRIF): Reproducibility Materials*
[Computer software and dataset].
GitHub. https://github.com/hllinas/CRIF-Index

This repository accompanies the manuscript
*Cumulative Relative Importance Factor:
Mathematical Foundations, Multiscale Dominance,
and Statistical Inference for Ranked Distributions*.

A version-specific DOI will be added when
the corresponding release is archived in Zenodo.

## Before Public Release

- Complete the final comparison between manuscript results and repository outputs.
- Confirm the correspondence between publication figures and generated files.
- Verify data provenance and redistribution permissions.
- Create a stable version tag corresponding to the submitted manuscript.
- Make the repository publicly accessible before manuscript submission.
