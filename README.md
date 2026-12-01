<img src="RIpart_logo.png" width="200" alt="RIpart logo" />

# RIpart Shiny Connect

[![License: GPL-3.0](https://img.shields.io/badge/license-GPL--3.0-0078B4?style=flat)](./LICENSE.txt)
[![Last commit](https://img.shields.io/github/last-commit/labrgrupo/RIpart_shiny_connect/main?style=flat&label=last%20commit&color=2ea44f)](https://github.com/labrgrupo/RIpart_shiny_connect/commits/main/)
![Version: 4.2.10-connect](https://img.shields.io/badge/version-4.2.10--connect-0078B4?style=flat)

<div align="justify">

RIpart Shiny Connect is the browser edition of RIpart, an R/Shiny application for proposing age and sex partitions for laboratory reference intervals (RIs). It runs on Posit Connect and provides a standalone HTML report for each analysis.

**[RIpart Shiny Connect repository](https://github.com/labrgrupo/RIpart_shiny_connect)** · [Quick start](#quick-start) · [How to cite RIpart](#how-to-cite-ripart) · [Version history](#version-history)

Open the URL of your hosted RIpart deployment to use the web edition. Use the instructions below to publish your own deployment.

## Quick start

The [RIpart Shiny Connect repository](https://github.com/labrgrupo/RIpart_shiny_connect) includes `app.R` and its deployment manifest. Keep `manifest.json` in the same directory as `app.R`.

1. In Posit Connect Cloud, choose the GitHub publishing workflow and select the repository and branch.
2. Select `app.R` as the primary file and publish the application.
3. Open the published URL in a browser.

Regenerate the manifest with `generate_manifest.R` after changing `app.R` or its package versions. [Posit Connect Cloud deployment guide](https://docs.posit.co/connect-cloud/how-to/r/shiny-r.html)

## Run an analysis

In **Configuration**, upload a `.csv`, `.txt`, `.xls` or `.xlsx` file, or load a demonstration dataset. Map the result and age columns and, if applicable, the sex or other binary group column. Review the age unit, active methods and analysis settings. Select **Generate Report** to start the analysis. The progress indicator shows the current stage, and the completion dialog offers the HTML download.

<details>
<summary>View the RIpart Shiny Connect interface</summary>

![RIpart Shiny Connect interface showing dataset selection and analysis settings](www/Interface_Shiny.png)

</details>

## Session outputs

| Output | Contents |
| --- | --- |
| **Download HTML report** | Standalone report with numbered tables, embedded figures, settings and a methods overview |

RIpart builds tables and figures in memory. The report is available in the completion dialog and on the **Proposed partition** tab for the current session. Download it before closing the session. Keep the input dataset, software version and HTML report to reproduce the analysis.

## Analytical workflow

**Age partitioning.** RIpart combines a regression tree (`rpart`), dynamic programming on robust percentile profiles, and binary segmentation for changes in mean and variance or in tail proportions. A candidate age threshold is evaluated using agreement across methods, support across repeated subsamples, the minimum group size, and a standardized difference based on P10, P50 and P90.

**Sex or group separation.** Within each pooled age band, RIpart compares the two levels using the same consensus and relevance criteria. When separation is retained, age is reassessed within each level. The final proposal is displayed as a numbered table and a decision tree drawn with `rpart.plot`, with empirical P10, P50 and P90 profiles for context. Estimate and validate reference intervals for the proposed groups separately.

## How to cite RIpart

If you use RIpart in published work, cite the software and report the version used.

> Dias, A. C. *RIpart Shiny Connect — Reference Interval Partitioning* (version 4.2.10-connect) [R Shiny software]. Grupo Lab R. [https://github.com/labrgrupo/RIpart_shiny_connect](https://github.com/labrgrupo/RIpart_shiny_connect)

## Version history

**v4.2.10-connect.** The browser edition uses session-specific results, embedded figures generated in memory and a downloadable HTML report. See [Releases](https://github.com/labrgrupo/RIpart_shiny_connect/releases) for published versions.

## Hosted version, documentation, and support

- See [RIpart Shiny](https://github.com/labrgrupo/RIpart_shiny) for the local edition and its file exports.
- Use the built-in demonstration datasets to explore the application. The **About** tab describes the methods and lists their references.
- Report reproducible problems through [GitHub Issues](https://github.com/labrgrupo/RIpart_shiny_connect/issues). Include the RIpart version, browser, error message and steps to reproduce the issue. Contact [Alan Carvalho Dias](mailto:alancdias@hotmail.com) or [Grupo Lab R](mailto:labrgrupo@gmail.com).

## License

Developed by Alan Carvalho Dias and Grupo Lab R. Distributed under the [GPL-3.0 license](./LICENSE.txt).

</div>
