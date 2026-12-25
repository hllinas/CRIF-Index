# CRIF-Index: reproduce all analyses for the revised manuscript (V2).
# Start a clean R session with the working directory at the repository root:
# source("run_all.R")
#
# The seven notebooks are knitted from their own directories so that
# relative input paths and ../figures and ../outputs remain valid.
# Rendered HTML reports are collected in reports/.

local({
  root <- normalizePath(getwd(), winslash = "/", mustWork = TRUE)

  files <- c(
    "experiments/01_powerlaw_asymptotics.Rmd",
    "experiments/02_multiscale_limit.Rmd",
    "experiments/03_reconstruction.Rmd",
    "experiments/04_sampling_uncertainty.Rmd",
    "experiments/05_robustness.Rmd",
    "empirical/06_CRIF_Scopus_case_study_BOTH.Rmd",
    "empirical/07_CRIF_babynames_case_study.Rmd"
  )

  # Expected output files. NA means only a newly generated, nonempty
  # file is required; other numbers are expected V2 CSV data-row counts.
  checks <- list(
    c("experiment1_asymptotics.csv" = NA_integer_),
    c("experiment2_multiscale_convergence.csv" = NA_integer_),
    c("experiment3_reconstruction_errors.csv" = 5L,
      "experiment3_stability_summary.csv" = 35L,
      "experiment3_stability_full.csv" = 17500L),
    c("experiment4_block_summary.csv" = 120L),
    c("experiment5_structural_discrepancies.csv" = 18L,
      "experiment5_misspecification_summary.csv" = 90L),
    c("CRIF_top9_profiles.csv" = 18L,
      "CRIF_top9_rounding_sensitivity.csv" = 6L),
    c("CRIF_babynames_ranked_data.csv" = 32469L,
      "CRIF_babynames_equal_blocks.csv" = 8L,
      "CRIF_babynames_tail_blocks.csv" = 2L)
  )

  # Preflight: do not start the simulations if files are missing.
  absent <- files[!file.exists(file.path(root, files))]
  if (length(absent)) {
    stop("Missing R Markdown files. Check the repository root and names:\n",
         paste(absent, collapse = "\n"), call. = FALSE)
  }

  # Detect common accidental use of V1 notebooks.
  markers <- c(
    "experiments/03_reconstruction.Rmd" = "experiment3_stability_summary.csv",
    "experiments/04_sampling_uncertainty.Rmd" = "experiment4_block_summary.csv",
    "experiments/05_robustness.Rmd" = "experiment5_misspecification_summary.csv",
    "empirical/06_CRIF_Scopus_case_study_BOTH.Rmd" = "CRIF_top9_rounding_sensitivity.csv",
    "empirical/07_CRIF_babynames_case_study.Rmd" = "CRIF_babynames_equal_blocks.csv"
  )
  for (f in names(markers)) {
    contents <- readLines(file.path(root, f), warn = FALSE)
    if (!any(grepl(markers[[f]], contents, fixed = TRUE))) {
      stop("This notebook does not contain the expected V2 output name:\n",
           f, "\nExpected: ", markers[[f]],
           "\nUse the final revised notebook before running all analyses.",
           call. = FALSE)
    }
  }

  # Dependencies used by the existing workflow and the new application.
  packages <- c("rmarkdown", "knitr", "ggplot2", "dplyr", "tidyr",
                "readr", "VGAM", "scales", "babynames")
  missing <- packages[!vapply(packages, requireNamespace, logical(1),
                             quietly = TRUE)]
  if (length(missing)) {
    stop("Install the missing R packages before continuing:\n",
         paste(missing, collapse = ", "), call. = FALSE)
  }
  if (!rmarkdown::pandoc_available()) {
    stop("Pandoc is required. Run from RStudio or install/configure Pandoc.",
         call. = FALSE)
  }
  baby_version <- as.character(utils::packageVersion("babynames"))
  if (!identical(baby_version, "1.0.1")) {
    stop("V2 uses babynames version 1.0.1; installed version: ",
         baby_version, ". Install the documented version before reproducing V2.",
         call. = FALSE)
  }

  # Verify the revised Table 3 input, including published probabilities.
  csv <- file.path(root, "empirical", "crif_keyword_data.csv")
  if (!file.exists(csv)) {
    stop("Missing input: empirical/crif_keyword_data.csv", call. = FALSE)
  }
  kw <- utils::read.csv(csv, check.names = FALSE, stringsAsFactors = FALSE)
  cols <- c("group", "rank", "keyword", "frequency", "rif_published",
            "probability_published")
  if (!all(cols %in% names(kw)) || nrow(kw) != 18L) {
    stop("Use the revised 18-row CSV with these six columns:\n",
         paste(cols, collapse = ", "),
         "\nCheck that the CSV is comma-delimited, not a single quoted column.",
         call. = FALSE)
  }
  numeric_cols <- c("rank", "frequency", "rif_published", "probability_published")
  if (!all(vapply(kw[numeric_cols], function(x) {
    is.numeric(x) && all(is.finite(x) & x > 0)
  }, logical(1)))) {
    stop("The four numeric fields must contain finite positive numbers.",
         call. = FALSE)
  }
  if (anyNA(kw$group) ||
      !setequal(unique(kw$group), c("Author keywords", "Index keywords")) ||
      !all(vapply(split(kw$rank, kw$group), function(x) {
        identical(sort(as.numeric(x)), as.numeric(1:9))
      }, logical(1)))) {
    stop("The input must contain ranks 1 to 9 in each keyword group.",
         call. = FALSE)
  }

  for (d in c("figures", "outputs", "reports")) {
    dir.create(file.path(root, d), recursive = TRUE, showWarnings = FALSE)
  }
  reports_dir <- normalizePath(file.path(root, "reports"), winslash = "/",
                               mustWork = TRUE)

  # Confirm that key results were generated during this render, not
  # merely left over from an older run. Allow 2 seconds for file-system
  # timestamp granularity (especially on Windows).
  check_outputs <- function(expected, started) {
    for (name in names(expected)) {
      path <- file.path(root, "outputs", name)
      info <- file.info(path)
      if (!file.exists(path) || is.na(info$size) || info$size == 0 ||
          is.na(info$mtime) || info$mtime < started - 2) {
        stop("Missing or stale output: outputs/", name,
             "\nCheck that the revised notebook generated this file.",
             call. = FALSE)
      }
      if (!is.na(expected[[name]])) {
        actual <- nrow(utils::read.csv(path, check.names = FALSE))
        if (actual != expected[[name]]) {
          stop("Unexpected number of data rows in outputs/", name,
               ": ", actual, " (expected ", expected[[name]], ").",
               call. = FALSE)
        }
      }
    }
  }

  for (i in seq_along(files)) {
    archivo <- normalizePath(file.path(root, files[[i]]),
                             winslash = "/", mustWork = TRUE)
    report <- paste0(tools::file_path_sans_ext(basename(archivo)), ".html")
    message("\n[", i, "/", length(files), "] Rendering: ", files[[i]])
    started <- Sys.time()
    rmarkdown::render(
      input = archivo,
      knit_root_dir = dirname(archivo),
      output_file = report,
      output_dir = reports_dir,
      envir = new.env(parent = globalenv()),
      quiet = FALSE
    )
    check_outputs(checks[[i]], started)
    report_path <- file.path(reports_dir, report)
    if (!file.exists(report_path) ||
        is.na(file.info(report_path)$mtime) ||
        file.info(report_path)$mtime < started - 2) {
      stop("Expected a new HTML report: ", report_path, call. = FALSE)
    }
    message("Checked: ", report_path)
  }

  message("\nAll seven V2 analyses completed successfully.")
  message("HTML reports: ", reports_dir)
  message("Figures: ", file.path(root, "figures"))
  message("Numerical outputs: ", file.path(root, "outputs"))
  message("Key output files and V2 row counts were checked.")
  message("Final manuscript-to-output numerical verification is still required.")
})
