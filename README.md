# Cumulative Relative Importance Factor (CRIF)[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25633870.svg)](https://doi.org/10.5281/zenodo.25633870)

Reproducibility materials for the **revised manuscript (V2)**, *Cumulative Relative Importance Factor: Mathematical Foundations, Multiscale Dominance, and Statistical Inference for Ranked Distributions*, by Humberto Llinas.

CRIF summarizes the dominance of a reference rank within a contiguous rank block. The repository supports the mathematical results, five numerical experiments, and two empirical applications in the revised manuscript.

## Repository contents

| Directory or file | Contents |
| --- | --- |
| `experiments/` | Five R Markdown numerical experiments. |
| `empirical/` | Two R Markdown applications and the published keyword input CSV. |
| `figures/` | Publication figures in vector PDF and high-resolution PNG formats. |
| `outputs/` | Numerical summaries, diagnostics, derived data, and simulation outputs (CSV and RDS where generated). |
| `reports/` | Rendered HTML reports. |
| `CRIF_Supplementary/` | Supplementary document, LaTeX source, figures S1–S5, tables S1–S4, and accompanying machine-readable results. |
| `run_all.R` | Main script for reproducing all seven analyses and checking key outputs. |
| `.gitignore` | Git exclusions for temporary and redundant local files. |

### Numerical experiments

1. `experiments/01_powerlaw_asymptotics.Rmd` — exact and asymptotic power-law CRIF profiles.
2. `experiments/02_multiscale_limit.Rmd` — proportional-rank convergence and multiscale dominance.
3. `experiments/03_reconstruction.Rmd` — exact distribution reconstruction and numerical perturbation/stability analysis.
4. `experiments/04_sampling_uncertainty.Rmd` — finite-sample estimation, bias, RMSE, delta-method and bootstrap uncertainty for general contiguous rank blocks.
5. `experiments/05_robustness.Rmd` — model misspecification, population power-law projection, structural discrepancies, and estimation/coverage assessment.

### Empirical applications

6. `empirical/06_CRIF_Scopus_case_study_BOTH.Rmd` — social resilience keyword frequencies and published fitted RIF/probability estimates, including rounding sensitivity.
7. `empirical/07_CRIF_babynames_case_study.Rmd` — US baby name frequencies for 2017, including equal-length blocks and conditional dominance versus cumulative probability mass.

## Reproduction

Use R and a working R Markdown installation with Pandoc (e.g., RStudio). Install the following packages if they are not already available:

```r
packages <- c(
  "rmarkdown", "knitr", "ggplot2", "dplyr", "tidyr",
  "readr", "VGAM", "scales", "babynames"
)
missing <- packages[!vapply(packages, requireNamespace,
                           logical(1), quietly = TRUE)]
if (length(missing)) install.packages(missing)
packageVersion("babynames")
```

The revised empirical application uses **babynames version 1.0.1**. If another version is installed, install version 1.0.1 before reproducing the manuscript.

Start a clean R session, set the working directory to the root of `CRIF-Index`, and execute:

```r
source("run_all.R")
```

The script checks input files, notebook revision markers, package availability, and the documented dataset version before rendering the seven notebooks. Each notebook is knitted from its own directory. Outputs are written to the root-level `figures/` and `outputs/` directories, and HTML reports are collected in `reports/`. The stochastic experiments may take several minutes or longer. Seeds are defined in the notebooks.

After each render, the script checks that key numerical files were regenerated and, where applicable, that their data-row counts match the revised analysis. These checks are not a substitute for comparing numerical values and figures against the manuscript.

### Reproducibility checks

| Analysis | Key CSV result | Expected data rows |
| --- | --- | ---: |
| Reconstruction stability | `experiment3_stability_summary.csv` | 35 |
| Perturbed profiles | `experiment3_stability_full.csv` | 17,500 |
| Sampling uncertainty | `experiment4_block_summary.csv` | 120 |
| Population projection | `experiment5_structural_discrepancies.csv` | 18 |
| Model misspecification | `experiment5_misspecification_summary.csv` | 90 |
| Keyword rounding sensitivity | `CRIF_top9_rounding_sensitivity.csv` | 6 |
| Baby name ranked data | `CRIF_babynames_ranked_data.csv` | 32,469 |
| Common equal-length blocks | `CRIF_babynames_equal_blocks.csv` | 8 |
| Final 100-rank blocks | `CRIF_babynames_tail_blocks.csv` | 2 |

### Reproducibility verification

On December 25, 2026, all seven analyses were successfully
executed from a fresh download of the GitHub repository
using R version 4.6.1 under Windows 11 x64.

The numerical results reported in the nine main manuscript
tables and four supplementary tables were verified against
the regenerated outputs at the reported precision.

The 18 main manuscript figures and five supplementary
figures were also verified against the regenerated graphics.

Detailed package versions are recorded in
`outputs/sessionInfo.txt`.

## Empirical data provenance

### Social resilience keywords

The analysis uses 18 previously published keyword records (nine leading author keywords and nine leading index keywords) from Table 3 of:

Llinas et al. (2026). *Modeling Rank Distribution and the Relative Importance Factor Index in Discrete Power-Law Models: Application to Social Resilience Using the Scopus Database*. Mathematics, 14(6), 966. <https://doi.org/10.3390/math14060966>.

The revised file `empirical/crif_keyword_data.csv` contains these six columns: `group`, `rank`, `keyword`, `frequency`, `rif_published`, and `probability_published`. The fitted RIF and fitted probabilities are used as published, with limited decimal precision. No complete Scopus export is required or redistributed. The empirical comparison is descriptive rather than a formal goodness-of-fit test.

### US baby names

The second application uses the 2017 data distributed in the R package `babynames`, version 1.0.1.

Wickham, H. (2021). *babynames: US Baby Names 1880–2017*. <https://doi.org/10.32614/CRAN.package.babynames>.

The analysis is based on the published name-frequency categories; it does not reconstruct suppressed or unobserved categories. The ranked data and derived summaries are generated by the notebook. The 2017 dataset is obtained through the R package, rather than by redistributing an unrestricted original collection.

## Supplementary materials

The separate supplementary PDF contains five supplementary figures, four tables, and a computational manifest:

- S1: Additional Monte Carlo results.
- S2: Additional social resilience keyword visualizations and rounding sensitivity.
- S3: Additional US baby name results.
- S4: Computational reproducibility.

The supplementary CSV files retain the precision of the generated numerical outputs. The supplementary document and figures complement, rather than replace, the main manuscript and the full R Markdown workflow.

## License and citation

The original software code in this repository
is distributed under the MIT License.
See the LICENSE file for details.

Third-party data and previously published
materials remain subject to their respective
licenses, attribution requirements, and
redistribution conditions.

If you use these materials, please cite
the associated CRIF manuscript and the
corresponding archived repository release.

### Archived release and persistent identifier

The reproducibility materials corresponding to
the revised manuscript (V2) are permanently
archived in Zenodo.

- **Version:** v2.0.0
- **Release date:** December 25, 2026
- **Version-specific DOI:** https://doi.org/10.5281/zenodo.25633870
- **Concept DOI (all versions):** https://doi.org/10.5281/zenodo.25633869
- **GitHub release:** https://github.com/hllinas/CRIF-Index/releases/tag/v2.0.0

For exact computational reproducibility,
please use the version-specific DOI.


## Release readiness checklist

- [x] Execute all seven final notebooks from a clean R session.
- [x] Verify key output files and expected data-row counts.
- [x] Verify manuscript and supplementary numerical results.
- [x] Verify manuscript and supplementary figures.
- [x] Document software licensing and empirical data provenance.
- [x] Make the repository publicly accessible.
- [x] Create a stable version tag and GitHub release.
- [x] Archive the release in Zenodo and obtain a DOI.
- [ ] Incorporate the archived release DOI into the revised manuscript.
