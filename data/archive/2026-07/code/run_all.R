scripts <- c(
  "00_install_packages.R",
  "01_download_sbdb.R",
  "02_compute_metrics.R",
  "03_visualize_and_diagnose.R",
  "04_class_specific_analysis.R"
)

for (script in scripts) {
  message("\n=== Running ", script, " ===")
  status <- system2("Rscript", script)
  if (!identical(status, 0L)) {
    stop("Script failed: ", script, call. = FALSE)
  }
}

message("\nComplete. See results/figures and results/tables.")
