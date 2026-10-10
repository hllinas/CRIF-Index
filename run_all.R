# Execute from the repository root. Requires rmarkdown and notebook dependencies.
files <- c(
  'experiments/01_powerlaw_asymptotics.Rmd',
  'experiments/02_multiscale_limit.Rmd',
  'experiments/03_reconstruction.Rmd',
  'experiments/04_sampling_uncertainty.Rmd',
  'empirical/06_CRIF_Scopus_case_study_BOTH.Rmd'
)
for (f in files) {
  message('Rendering ', f)
  rmarkdown::render(f, knit_root_dir = dirname(f), quiet = FALSE)
}
