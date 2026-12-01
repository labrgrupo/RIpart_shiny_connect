# ![RIpart Shiny Connect](https://img.shields.io/badge/RIpart%20Shiny%20Connect-0d47a1?style=for-the-badge&logoColor=white)

[Run locally](#run-locally) · [Publish to Posit Connect](#publish-to-posit-connect) · [Connect repository](https://github.com/labrgrupo/RIpart_shiny_connect) · [Local RIpart repository](https://github.com/labrgrupo/RIpart_shiny)

<img src="RIpart_logo.png" alt="RIpart logo" width="185" align="right" />

**RIpart Shiny Connect** is the cloud edition of Reference Interval Partitioning, an R Shiny application that proposes groups by age and sex for separate estimation of laboratory reference intervals. It combines a regression tree, robust profile segmentation, detection of changes in mean and variance, and detection of changes in the distribution tails. The final proposal uses resampling support, a minimum group size and a standardized difference between groups.

The application accepts CSV, TXT, XLS and XLSX files. Select the result and age columns and, when available, the sex or grouping column. Built-in datasets are available for demonstration. The graphical profiles show P10, P50 and P90 as descriptive percentiles. The final table lists the proposed groups for subsequent reference interval estimation.

**Version 4.2.10-connect** · Developed by Alan Carvalho Dias · Powered by LabR Group

## Reports and session data

Select **Generate Report** to run the analysis. The application shows progress and opens the proposed partition after successful completion. The standalone HTML report is available from the completion dialog and the **Proposed partition** tab, and includes the numbered tables, embedded figures, configuration and method notes.

Each browser session has its own analysis state. Figures are rendered in memory and tables are assembled as HTML. Uploaded files and worker files are temporary. Closing or clearing the session discards the analysis. Download the HTML before leaving to keep a copy.

## Repository contents

| File | Purpose |
| --- | --- |
| `app.R` | Shiny interface, statistical workflow, embedded assets and HTML report |
| `manifest.json` | Posit deployment manifest with the R version, package records and app checksum |
| `generate_manifest.R` | Regenerates the manifest from the installed R packages |
| `RIpart_logo.png` | Project logo for the README |
| `LICENSE.txt` | GNU General Public License, version 3 |
| `.gitignore` | Excludes local workspace, configuration and output files from Git |

## Run locally

Open R in the directory containing `app.R`. The deployment manifest was generated with R 4.5.0.

```r
install.packages(c("shiny", "callr", "shinythemes", "kableExtra",
                   "readxl", "rpart", "rpart.plot", "base64enc",
                   "htmltools", "ragg", "png"))
shiny::runApp(".")
```

## Publish to Posit Connect

Commit the contents of this directory to a GitHub repository for RIpart. In Posit Connect Cloud, create a Shiny for R deployment from GitHub, select the repository and branch, and select `app.R` as the primary file. Keep `manifest.json` next to `app.R`. [Posit Connect Cloud deployment guide](https://docs.posit.co/connect-cloud/how-to/r/shiny-r.html)

For a Posit Connect server, publish the application from a configured RStudio session or import it as Git-backed content if your server supports that workflow. [Publishing from R](https://docs.posit.co/connect/user/publishing-r/) · [Git-backed content](https://docs.posit.co/connect/user/git-backed/)

Regenerate and commit the manifest after changing `app.R` or its package versions.

```r
install.packages("rsconnect")
source("generate_manifest.R")
```

## License

RIpart is distributed under GPL-3.0. [License text](LICENSE.txt)
