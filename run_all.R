
# CRIF-Index: Reproduce all numerical experiments
# Run this script from the repository root.

root <- normalizePath(
  getwd(),
  winslash = "/",
  mustWork = TRUE
)

files <- c(
  "experiments/01_powerlaw_asymptotics.Rmd",
  "experiments/02_multiscale_limit.Rmd",
  "experiments/03_reconstruction.Rmd",
  "experiments/04_sampling_uncertainty.Rmd",
  "empirical/06_CRIF_Scopus_case_study_BOTH.Rmd"
)

for (f in files) {

  message("\nRendering: ", f)

  archivo <- normalizePath(
    file.path(root, f),
    winslash = "/",
    mustWork = TRUE
  )

  rmarkdown::render(
    input = archivo,
    knit_root_dir = dirname(archivo),
    quiet = FALSE
  )
}

message("\nAll analyses completed.")

