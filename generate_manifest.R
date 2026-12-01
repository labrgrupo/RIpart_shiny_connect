# Run from the repository root after installing the application packages.
options(repos = c(CRAN = "https://cloud.r-project.org"))

if (!requireNamespace("rsconnect", quietly = TRUE)) {
  stop("Install the rsconnect package before regenerating the manifest.")
}

rsconnect::writeManifest(
  appDir = ".",
  appFiles = "app.R",
  appPrimaryDoc = "app.R",
  appMode = "shiny"
)
