<img src="./RIpart_logo.png" width="200" alt="RIpart logo" />

# RIpart Shiny Connect

[![License: GPL-3.0](https://img.shields.io/badge/license-GPL--3.0-0078B4?style=flat)](./LICENSE.txt)
[![Last commit](https://img.shields.io/github/last-commit/labrgrupo/RIpart_shiny_connect/main?style=flat&label=last%20commit&color=2ea44f)](https://github.com/labrgrupo/RIpart_shiny_connect/commits/main/)
![Version: 4.6.10](https://img.shields.io/badge/version-4.6.10-0078B4?style=flat)

<div align="justify">

RIpart proposes groups for separate laboratory reference interval (RI) estimation. It evaluates **age**, **sex or another two-level grouping variable**, and **one optional categorical variable**, such as measurement procedure, analyzer model, manufacturer, or site. Estimate the RIs for the proposed groups and assess whether their reference limits differ enough to justify separate intervals.

This edition runs in a browser on **Posit Connect Cloud**. Review the results in Shiny and download a standalone HTML report with the settings, tables, and figures from the run. For saved settings and separate file exports, use the [RIpart Shiny local edition](https://github.com/labrgrupo/RIpart_shiny).

**[Open RIpart on Posit Connect Cloud](https://labrgroup-ripart.share.connect.posit.cloud/)**

[Run an analysis](#run-an-analysis) · [Analytical workflow](#analytical-workflow) · [Read and download the results](#read-and-download-the-results) · [Deploy or update](#deploy-or-update-on-posit-connect-cloud)

## Run an analysis

1. In **Configuration**, upload a `.csv`, `.txt`, `.xls`, or `.xlsx` file with one row per result, or load the embedded `livertests` example from the `reflimR` package. The example contains 612 records with age, sex, group, and results for eight analytes.
2. Select the result column for one analyte, the age column, and the age unit. To compare groups within age bands, select sex or another two-level grouping variable. If you want to compare categories within the resulting groups, select a separate categorical column. You can also include qualifying category splits in the proposed partition and decision tree.
3. Review the minimum group size, the permissible bias ratio (BRp), and the transformation setting. With the default minimum of 120 results per group, the run requires at least **360 valid results** after applying the selected data and group settings.
4. Click **Generate Report**. The dialog shows the processing stages. On completion, review **Proposed partition** and select **Download HTML report** to save the report.

## Analytical workflow

### Data preparation and outlier assessment

RIpart expects data already selected for the analysis. It retains records with finite ages and results and, when a grouping variable is selected, a valid group value. It then fits age-dependent **P0.3 and P99.7** limits on the original result scale using quantile regression. It fits the limits separately for each mapped sex, or jointly when sex is unmapped. Results strictly outside the fitted limits are excluded from partitioning.

| Data available for each fit | Model |
| --- | --- |
| Fewer than 500 valid results or fewer than two distinct ages | The analysis retains all valid records for that group. |
| At least 500 results and two distinct ages | RIpart fits linear quantile regression unless the spline criteria are met. |
| At least 1,000 results and four distinct ages | RIpart first fits a natural cubic spline with three degrees of freedom. If this fit is invalid, it tries a linear fit. |

If RIpart cannot fit valid limits, it retains all valid records in that group and continues the analysis. After outlier assessment, the automatic transformation uses the natural logarithm when all retained results are positive and the absolute Bowley skewness decreases by at least 0.05. A log transformation can also be selected explicitly.

### Partitioning and consensus

RIpart first tests age thresholds in the pooled data. It then evaluates sex or group separation within age bands, reassesses age within eligible separated groups, and compares pairs of eligible categories within the resulting partitions when a categorical column is selected.

| Method | What it evaluates |
| --- | --- |
| Regression tree (`rpart`) | Splits that reduce within-group variation around the mean. |
| Robust percentile profile segmentation | Changes in P10, P50, and P90 using dynamic programming for age. |
| Changes in mean and variance | Improvement in Gaussian likelihood when groups have separate means and variances. |
| Changes in tail proportions | Differences in the proportions below the pooled P10, between P10 and P90 inclusive, and above the pooled P90. |

The four methods share random subsamples drawn without replacement. Each subsample uses half the available results, rounded down and capped at 50,000. The number of subsamples is set from the pooled sample size after preprocessing, with a shared sampling budget for categorical comparisons.

A proposed split requires **at least two of four methods** to support it in **at least 60% of subsamples each**. For age thresholds, support is matched within ±1 unit of age. Each resulting group must meet the configured minimum size, and the **Robust Bias Ratio** must reach **BRp**. This ratio is the largest absolute difference across P10, P50, and P90 divided by the pooled robust standard deviation. BRp is selectable at **0.375** (default), **0.250**, or **0.125**. The 95% bootstrap confidence intervals shown for sex and category comparisons quantify uncertainty in the ratio when estimable.

A full categorical split qualifies when every observed category meets the minimum size and every pair supports separation. Adding qualifying splits to the proposed partition also requires enabling that option and keeping the proposal within the **30-group** limit. See **About RIpart** for formulas, settings, and references.

## Read and download the results

| Tab | Contents |
| --- | --- |
| **Proposed partition** | Final groups, descriptive statistics, and a decision tree. |
| **Age: consensus between methods** | Candidate thresholds, support by method, and decisions for pooled data and eligible subgroups. |
| **Sex: consensus between methods** | Support and separation decisions by age band, with effect estimates where available. |
| **Categorical data** | Pairwise comparisons, descriptive statistics, and density plots where available. |
| **Removed outliers** | Counts and percentages of excluded results by sex and age band, with age-dependent limits when fitted. |
| **About RIpart** | Methods, decision criteria, formulas, and references. |

The **Download HTML report** button appears when the run finishes. The report includes the analysis settings and embeds its tables and figures in a single file.

## Repository files

| File | Purpose |
| --- | --- |
| [`app.R`](./app.R) | Shiny application, analytical workflow, and HTML report. The app header logo is embedded in this file. |
| [`manifest.json`](./manifest.json) | Posit Connect Cloud deployment manifest with the R version, dependencies, and `app.R` checksum. |
| [`generate_manifest.R`](./generate_manifest.R) | Regenerates the deployment manifest and checks that `shinyjs` and `quantreg` are included. |
| [`.gitignore`](./.gitignore) | Excludes local R and RStudio files, deployment metadata, and local output folders from Git. |
| [`RIpart_logo.png`](./RIpart_logo.png) | Logo displayed in this README. |
| [`LICENSE.txt`](./LICENSE.txt) | GNU General Public License, version 3. |

## Deploy or update on Posit Connect Cloud

The checked-in manifest targets **R 4.5.0**. To publish the current app, select the repository and branch in Posit Connect Cloud and use `app.R` as the primary file.

When changing the application code or its dependencies, run `source("generate_manifest.R")` from the repository root in the R environment used to prepare the deployment. The direct application packages are `shiny`, `callr`, `shinyjs`, `shinythemes`, `kableExtra`, `readxl`, `rmarkdown`, `rpart`, `rpart.plot`, `base64enc`, `htmltools`, and `quantreg`. The generator also requires `rsconnect`.

Commit `app.R` and `manifest.json` together and push to the configured branch. If automatic publishing is enabled, the push triggers publication. Otherwise, republish from Posit Connect Cloud. After deployment, run the embedded example and confirm that the HTML report downloads.

[Deploy Shiny from GitHub](https://docs.posit.co/connect-cloud/how-to/r/shiny-r.html#deploy-from-github) · [Specify R dependencies](https://docs.posit.co/connect-cloud/how-to/r/dependencies.html)

## How to cite RIpart

If you use RIpart in published work, cite the software and record the version displayed in the app.

> Dias, A. C. *RIpart Shiny Connect — Reference Interval Partitioning* (version 4.6.10) [R Shiny software]. Grupo Lab R. [https://github.com/labrgrupo/RIpart_shiny_connect](https://github.com/labrgrupo/RIpart_shiny_connect)

## Support and license

Report reproducible problems through [GitHub Issues](https://github.com/labrgrupo/RIpart_shiny_connect/issues). Include the RIpart version, the error message, and the relevant deployment log if applicable.

Developed by Alan Carvalho Dias and Grupo Lab R. Distributed under the [GPL-3.0 license](./LICENSE.txt).

</div>
