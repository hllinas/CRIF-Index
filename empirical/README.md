# Empirical Data: Social Resilience Keywords

## Data source

The file `crif_keyword_data.csv` contains 18 records corresponding to the top nine author keywords and the top nine index keywords reported in Table 3 of:

Llinas et al. (2026). *Modeling Rank Distribution and the Relative Importance Factor Index in Discrete Power-Law Models: Application to Social Resilience Using the Scopus Database*. Mathematics, 14(6), 966.

https://doi.org/10.3390/math14060966

## Data description

The dataset contains the following variables:

- `group`: Keyword category (author keywords or index keywords).
- `rank`: Position in the reported ranking.
- `keyword`: Keyword label.
- `frequency`: Observed keyword frequency.
- `rif_published`: Published fitted Relative Importance Factor (RIF), rounded as reported in the source article.

## Reproducibility

The R Markdown file `06_CRIF_Scopus_case_study_BOTH.Rmd` computes cumulative relative importance factors (CRIF) from observed frequencies and reconstructs model-implied CRIF values from published fitted RIFs.

The analysis uses only the 18 records provided in `crif_keyword_data.csv`. Access to the original Scopus export is not required to reproduce these calculations.

## Interpretation and limitations

The dataset represents a selected subset of published keyword results, not the complete Scopus database.

Model-implied CRIF values are approximate because the published fitted RIFs are rounded.

Comparisons between empirical and model-implied CRIF profiles are descriptive and should not be interpreted as formal goodness-of-fit tests.

## Attribution and reuse

The underlying keyword statistics originate from the previously published article cited above. Users should cite that publication when reusing these data.

The repository's MIT software license applies to the original code and does not automatically grant additional rights over third-party source data.
