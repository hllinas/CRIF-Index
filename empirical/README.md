# Empirical Applications of CRIF

This directory contains the data and reproducible R Markdown
analyses for the two empirical applications presented in the
revised manuscript:

**Cumulative Relative Importance Factor: Mathematical Foundations,
Multiscale Dominance, and Statistical Inference for Ranked Distributions.**

## 1. Social Resilience Keywords

### Data source

The file `crif_keyword_data.csv` contains 18 records corresponding
to the top nine author keywords and the top nine index keywords
reported in Table 3 of:

Llinás et al. (2026). *Modeling Rank Distribution and the Relative
Importance Factor Index in Discrete Power-Law Models: Application
to Social Resilience Using the Scopus Database*.
Mathematics, 14(6), 966.

https://doi.org/10.3390/math14060966

### Data description

The dataset contains the following variables:

- `group`: Keyword category (author keywords or index keywords).
- `rank`: Position in the reported ranking.
- `keyword`: Keyword label.
- `frequency`: Observed keyword frequency.
- `rif_published`: Published fitted Relative Importance Factor (RIF).
- `probability_published`: Probability reported in the source article.

### Reproducibility

The R Markdown file `06_CRIF_Scopus_case_study_BOTH.Rmd`
computes empirical CRIF values from observed frequencies and
reconstructs model-implied CRIF values from published fitted RIFs.

The analysis includes cumulative dominance profiles, rank-block
matrices, comparisons between empirical and model-implied
representations, and sensitivity to the rounding of published
RIF estimates.

Access to the original Scopus export is not required.

### Interpretation and limitations

The dataset represents a selected subset of published keyword
results, not the complete Scopus keyword frequency distributions.

Model-implied CRIF values are approximate because the published
fitted RIFs are reported with limited numerical precision.

Comparisons between empirical and model-implied CRIF profiles
are descriptive and should not be interpreted as formal
goodness-of-fit tests.

## 2. US Baby Names

### Data source

The second empirical application uses publicly available
US baby-name frequencies from the Social Security
Administration (SSA), accessed through the R package
`babynames`, version 1.0.1.

- SSA: https://www.ssa.gov/oact/babynames/
- R package: https://cran.r-project.org/package=babynames
- Package repository: https://github.com/hadley/babynames
- Package DOI: https://doi.org/10.32614/CRAN.package.babynames

### Data description

The analysis uses the 2017 records, separately for female
and male names.

The ranked empirical distributions contain:

| Group | Number of ranks | Total recorded frequency |
|---|---:|---:|
| Female | 18,309 | 1,711,811 |
| Male | 14,160 | 1,834,490 |

Names are ranked by decreasing observed frequency.
Empirical probabilities are obtained by normalizing the
recorded frequencies within each group.

### Reproducibility

The R Markdown file `07_CRIF_babynames_case_study.Rmd`
accesses the dataset directly from the `babynames` R package.

The analysis examines rank-frequency distributions,
first-rank CRIF profiles, selected rank blocks, and
multiscale dominance patterns.

No external data download or restricted database access
is required beyond installing the necessary R packages.

### Interpretation and limitations

The dataset excludes names recorded fewer than five times
within the corresponding year and sex category.

Consequently, the empirical distributions represent the
available SSA records rather than all possible baby names.

The analysis is descriptive and does not require a fitted
power-law model.

## 3. Computational reproduction

Both empirical applications can be reproduced by executing
`run_all.R` from the repository root.

The generated materials are stored in:

- `../figures/`: Publication-quality PDF and PNG figures.
- `../outputs/`: Derived numerical results and datasets.
- `../reports/`: Rendered HTML reports.

Detailed software and package versions are recorded in
`../outputs/sessionInfo.txt`.

## 4. Attribution and licensing

Users reusing the social resilience keyword statistics
should cite the original Mathematics article.

The `babynames` R package is distributed under CC0.

The repository's MIT license applies to the original
software and associated documentation. It does not
automatically grant additional rights over third-party
source materials, which remain subject to their respective
licensing conditions.
