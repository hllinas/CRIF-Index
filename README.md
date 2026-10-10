# Cumulative Relative Importance Factor (CRIF)

Reproducibility materials for the manuscript **Cumulative Relative Importance Factor: Mathematical Foundations, Multiscale Dominance, and Statistical Inference for Ranked Distributions**.

## Contents

- `experiments/`: four R Markdown numerical experiments (asymptotics, multiscale limit, reconstruction, and sampling uncertainty).
- `empirical/`: R Markdown case study and the published top-nine keyword frequencies and fitted RIF values.
- `outputs/`: supplied derived CSV results.
- `reports/`: supplied rendered HTML reports.
- `figures/`: generated publication figures in PDF and PNG formats.

## Reproduction

Install R, RStudio (optional), and R packages `rmarkdown`, `knitr`, `ggplot2`, `dplyr`, `tidyr`, `readr`, and `VGAM` (the first experiment uses `VGAM::zeta`). Additional dependencies may be required depending on local configuration.

From the **repository root**, run:

```r
rmarkdown::render('experiments/01_powerlaw_asymptotics.Rmd', knit_root_dir='experiments')
rmarkdown::render('experiments/02_multiscale_limit.Rmd', knit_root_dir='experiments')
rmarkdown::render('experiments/03_reconstruction.Rmd', knit_root_dir='experiments')
rmarkdown::render('experiments/04_sampling_uncertainty.Rmd', knit_root_dir='experiments')
rmarkdown::render('empirical/06_CRIF_Scopus_case_study_BOTH.Rmd', knit_root_dir='empirical')
```

The four numerical experiments use paths relative to `experiments/` and generate files in `figures/` and `outputs/`. The empirical notebook now also writes to the shared root-level `figures/` and `outputs/` directories, exactly like the four numerical experiments. Its input file remains in `empirical/crif_keyword_data.csv`.

## Reproducibility status

All five R Markdown analyses were successfully executed on Windows using RStudio on October 10, 2026.

The complete workflow was also executed successfully after restarting R, confirming that the analyses do not depend on objects retained from a previous R session.

All analyses completed without execution errors. Generated figures, numerical outputs, and HTML reports are included in the repository.

Independent verification of numerical results against the final manuscript remains pending.

## Provenance

The empirical `crif_keyword_data.csv` contains the nine leading author keywords and nine leading index keywords, including reported frequencies and published rounded fitted RIFs, from:

Llinas et al. (2026), *Modeling Rank Distribution and the Relative Importance Factor Index in Discrete Power-Law Models: Application to Social Resilience Using the Scopus Database*, *Mathematics* 14(6), 966. https://doi.org/10.3390/math14060966

These top-nine derived data are not the complete Scopus export. Model-implied CRIF based on rounded published RIF values is approximate and is not a formal goodness-of-fit test.

## Before public release

1. Verify the generated figures and numerical results against the final manuscript.
2. Add a version tag or Zenodo DOI for a stable citation.

The reproduction script has been successfully executed in a fresh R session, and an MIT license has been added for the original software code. Data provenance and reuse limitations are documented separately.

