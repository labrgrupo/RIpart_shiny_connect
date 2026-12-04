<img src="RIpart_logo.webp" width="200" alt="RIpart logo" />

# RIpart Shiny Connect — Hosted edition

[![License: GPL-3.0](https://img.shields.io/badge/license-GPL--3.0-0078B4?style=flat)](./LICENSE.txt)
[![Last commit](https://img.shields.io/github/last-commit/labrgrupo/RIpart_shiny_connect/main?style=flat&label=last%20commit&color=2ea44f)](https://github.com/labrgrupo/RIpart_shiny_connect/commits/main/)
![Version: 4.4.7](https://img.shields.io/badge/version-4.4.7-0078B4?style=flat)

<div align="justify">

This repository contains the **hosted edition of RIpart for Posit Connect Cloud**. Open the published app in a browser to configure an analysis and inspect the results during the Shiny session. The hosted edition has no save or download controls for figures, tables, data, HTML reports, or analysis settings. For local execution in RStudio with file export and saved settings, use the [RIpart Shiny local edition](https://github.com/labrgrupo/RIpart_shiny).

RIpart identifies candidate groups for separate laboratory reference intervals (RIs) by evaluating **age, sex or another two-level grouping variable, and one optional categorical variable selected by the user**. Examples include a measurement procedure, analyzer model, manufacturer, or laboratory site. Estimate and validate the RIs for the proposed groups separately.

[Run an analysis](#run-an-analysis) · [Repository files](#repository-files) · [Deploy or update on Posit Connect Cloud](#deploy-or-update-on-posit-connect-cloud) · [How to cite RIpart](#how-to-cite-ripart)

## Run an analysis

1. In **Configuration**, upload a `.csv`, `.txt`, `.xls`, or `.xlsx` file, or load a demonstration dataset. Select the result column for one analyte and the age column. Select the sex or other two-level grouping column if applicable.
2. If you want to evaluate a categorical variable, select its column under **Categorical column (optional)**. Use a different column from the result, age, and sex or group columns. You can set a short name for figures and enable the inclusion of full category splits in the proposed partition and decision tree.
3. Review the settings and click **Run Analysis**. The progress dialog shows the current stage. When the run finishes, open **Proposed partition** to view the table and decision tree. Use **Categorical data** to review pairwise comparisons, descriptive statistics, and kernel density plots where available.

## Analytical workflow

RIpart identifies age thresholds in the pooled data first. It then evaluates separation by sex or another two-level variable within each age band and reassesses age within eligible separated groups. When a categorical column is supplied, it compares pairs of eligible categories within each resulting partition.

The workflow uses a regression tree, robust percentile profiles, and methods for detecting changes in mean and variance and in tail proportions. Retaining a division requires stable support across subsamples, consensus among active methods, adequate group sizes, and a Robust Bias Ratio that reaches the selected threshold. A full split by category requires each observed category to meet the sample-size minimum and each pair to meet the separation criteria. Review the **About RIpart** tab for the methods, formulas, and references.

## Repository files

| File | Purpose |
| --- | --- |
| [`app.R`](./app.R) | Shiny application entry point. It defines the interface, statistical workflow, and display of results in the browser. The logo used in the app header is embedded in this file. |
| [`manifest.json`](./manifest.json) | Deployment manifest used by Posit Connect Cloud. It records the Shiny application mode, R version, package dependencies, and the checksum of the app file included in the deployment. |
| [`generate_manifest.R`](./generate_manifest.R) | Maintenance script. Run it from the repository root to regenerate `manifest.json` with `rsconnect::writeManifest()`. It registers `app.R` as the primary file and only application file in the deployment manifest. |
| [`.gitignore`](./.gitignore) | Keeps local R workspace and history files, RStudio metadata, `.Renviron`, local `rsconnect/` metadata, and `Outputs/` out of Git. |
| [`LICENSE.txt`](./LICENSE.txt) | Full text of the GNU General Public License, version 3. |
| [`RIpart_logo.webp`](./RIpart_logo.webp) | Logo displayed at the top of this README. |
| `README.md` | Instructions for users and maintainers of the hosted edition. |

## Deploy or update on Posit Connect Cloud

1. Open the repository root in R, where `app.R` and `generate_manifest.R` are located. Install the application packages and `rsconnect` in the R environment used to prepare the deployment, then regenerate `manifest.json`.

   ```r
   install.packages(c("rsconnect", "shiny", "callr", "shinythemes",
                      "kableExtra", "readxl", "rpart", "rpart.plot"))
   source("generate_manifest.R")
   ```

2. Commit `app.R` and the regenerated `manifest.json` together. Push to the branch configured in Posit Connect Cloud. Regenerate the manifest after changing the app or its dependencies so that the deployment metadata matches the version being published.
3. For a first deployment, select **Shiny** in Posit Connect Cloud, choose the GitHub repository and branch, and select `app.R` as the primary file. For updates, a push to the connected branch triggers publication when **Automatically publish on push** is enabled. Otherwise, use **Republish**.
4. Check the deployment log, then open the published app and run a demonstration analysis to verify the results tabs.

[Posit documentation for deploying Shiny from GitHub](https://docs.posit.co/connect-cloud/how-to/r/shiny-r.html#deploy-from-github) · [Posit documentation for R dependencies](https://docs.posit.co/connect-cloud/how-to/r/dependencies.html)

## How to cite RIpart

If you use RIpart in published work, cite the software and report the version used.

> Dias, A. C. *RIpart Shiny Connect — Reference Interval Partitioning* (version 4.4.7) [R Shiny software]. Grupo Lab R. [https://github.com/labrgrupo/RIpart_shiny_connect](https://github.com/labrgrupo/RIpart_shiny_connect)

## Support and license

Report reproducible issues through [GitHub Issues](https://github.com/labrgrupo/RIpart_shiny_connect/issues). Include the RIpart version, the error message, and the relevant portion of the deployment log if applicable.

Developed by Alan Carvalho Dias and Grupo Lab R. Distributed under the [GPL-3.0 license](./LICENSE.txt).

</div>
