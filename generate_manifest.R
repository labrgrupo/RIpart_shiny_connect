# Run from the repository root after installing the application packages.
options(repos = c(CRAN = "https://cloud.r-project.org"))

if (!requireNamespace("rsconnect", quietly = TRUE)) {
  stop("Install the rsconnect package before regenerating the manifest.")
}

# Verify that both packages will be included before replacing the manifest.
required <- c("shinyjs", "quantreg")
installed <- vapply(required, requireNamespace, logical(1), quietly = TRUE)
if (any(!installed)) {
  stop("Install the required packages before regenerating the manifest: ",
       paste(required[!installed], collapse = ", "), call. = FALSE)
}

dependencies <- rsconnect::appDependencies(
  appDir = ".",
  appFiles = "app.R",
  appMode = "shiny"
)
missing <- setdiff(required, dependencies$Package)
if (length(missing)) {
  stop("The dependency list is missing: ", paste(missing, collapse = ", "),
       ". Check app.R and renv.lock, if present.", call. = FALSE)
}

rsconnect::writeManifest(
  appDir = ".",
  appFiles = "app.R",
  appPrimaryDoc = "app.R",
  appMode = "shiny"
)
