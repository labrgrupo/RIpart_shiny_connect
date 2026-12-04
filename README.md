<img src="RIpart_logo.png" width="200" alt="RIpart logo" />

# RIpart Shiny

[![License: GPL-3.0](https://img.shields.io/badge/license-GPL--3.0-0078B4?style=flat)](./LICENSE.txt)
[![Last commit](https://img.shields.io/github/last-commit/labrgrupo/RIpart_shiny/main?style=flat&label=last%20commit&color=2ea44f)](https://github.com/labrgrupo/RIpart_shiny/commits/main/)
![Version: 4.4.7](https://img.shields.io/badge/version-4.4.7-0078B4?style=flat)

<div align="justify">

RIpart is an R/Shiny application that identifies candidate groups for separate laboratory reference intervals (RIs). It evaluates partitioning by **age, sex or another two-level grouping variable, and one optional categorical variable selected by the user**. The categorical variable can represent a measurement procedure, analyzer model, manufacturer, laboratory site, or another characteristic recorded in the dataset.

This edition runs locally in RStudio and saves the analysis outputs on your computer. RIpart proposes partitions. Estimate and validate the RIs for the proposed groups separately.

**[RIpart Shiny repository](https://github.com/labrgrupo/RIpart_shiny)** · [Quick start](#quick-start) · [Run an analysis](#run-an-analysis) · [How to cite RIpart](#how-to-cite-ripart) · [Version history](#version-history)

## Quick start

Install [R](https://cran.r-project.org/) and [RStudio Desktop](https://docs.posit.co/ide/user/download.html). An internet connection is required to install the R packages.

1. Place the local `app.R` in a folder where you can write files.
2. Open `app.R` in RStudio and install the required packages from the R console.

   ```r
   install.packages(c("shiny", "callr", "shinyjs", "shinythemes", "kableExtra",
                      "readxl", "rmarkdown", "rpart", "rpart.plot", "base64enc"))
   ```

3. Click **Run App** and keep the R session running while you use RIpart.

For subsequent runs, open `app.R` in RStudio and click **Run App**.

## Run an analysis

1. In **Configuration**, upload a `.csv`, `.txt`, `.xls`, or `.xlsx` file, or load a demonstration dataset.
2. Select the result column for one analyte, the age column, and, if applicable, the sex or other two-level grouping column.
3. To compare a variable with two or more categories, select its column under **Categorical column (optional)**. Use a separate column for this variable. For example, select `MODEL` to compare results from different analyzer models. You can enter a short name for the plots and tree and choose whether to include full category splits in the proposed partition and decision tree.
4. Review the age unit, active methods, and analysis settings. Click **Generate Report**. The progress dialog shows each stage, and the completion dialog offers a download of the standalone HTML report.

Review the **Proposed partition** tab for the consolidated table and decision tree. In **Categorical data**, review the recommendation for each age and sex group, the evidence for each pair of categories, descriptive statistics, and kernel density plots where available.

<details>
<summary>View the RIpart Shiny interface</summary>

![RIpart Shiny interface showing dataset selection and analysis settings](www/Interface_Shiny.png)

</details>

## Local outputs

| Folder or file | Contents |
| --- | --- |
| `Outputs/Figures/` | PNG figures at 600 DPI |
| `Outputs/Spreadsheets/` | Numbered CSV tables and the records used in the analysis |
| `Outputs/Report_HTML/` | Standalone HTML report |
| `Outputs/saved_params.Rds` | Saved input selections and analysis settings |

Each successful run replaces the previous analysis files in `Outputs`. Before an analysis, **Save Configuration** saves the current selections. After a completed run, it re-exports the results and settings from that run. If you change the inputs and want to apply them, click **Generate Report**. The HTML report's **Configuration** tab records the settings used.

## Analytical workflow

### Order of partitioning

1. **Age.** RIpart searches for age thresholds across all analyzed results.
2. **Sex or another two-level grouping variable.** RIpart compares the two groups within each pooled age band when both meet the minimum sample size. Adjacent bands that support separation are joined into a region. Within each region, age thresholds are reassessed separately for each group with at least twice the minimum sample size.
3. **Optional categorical variable.** RIpart compares eligible categories pairwise within each resulting partition. A category is eligible when it meets the minimum sample size. RIpart recommends a full split when every observed category is eligible and every pair has an estimable effect and meets the separation criteria. If at least one pair supports separation and the full-split criteria are unmet, the app flags the supported pairs for review. When **Include category in the proposed partition and decision tree** is enabled, full category splits can be incorporated into the consolidated table and tree within the 30-group limit.

### Statistical methods

| Method | Age analysis | Two-group comparisons |
| --- | --- | --- |
| Regression tree (CART, `rpart`) | Searches for age thresholds that reduce the sum of squared deviations from group means. | Supports separation when the fitted tree splits by group. |
| Robust percentile profile | Uses dynamic programming to segment the P10, P50, and P90 profiles across age blocks. It selects the solution with the most cuts that meets the group-size and relevance criteria. | Compares the three percentiles directly and supports separation when the Robust Bias Ratio reaches BRp. |
| Changes in mean and variance | Uses binary segmentation with a Gaussian likelihood to detect changes in mean and variance. | Compares a common mean and variance with group-specific means and variances. |
| Changes in tail proportions | Uses binary segmentation with a multinomial likelihood to detect changes in the proportions below pooled P10, at or between pooled P10 and P90, and above pooled P90. | Compares the proportions in these same three ranges between groups. |

Both likelihood methods require an improvement exceeding a BIC-type penalty of `3 × log(n)`, where `n` is the sample size for that method run. The pooled P10 and P90 used to define the tail ranges are calculated from the prepared dataset and held fixed across subsamples.

### Consensus and relevance

Within each analysis, all active methods use the same random subsamples drawn without replacement. A method supports a division if it proposes it in at least **60%** of the subsamples. For age thresholds, cuts within **±1 unit of the selected age scale** count toward support. Consensus requires at least half of the active methods, rounded up, with a minimum of two when multiple methods are active. A single active method can establish support on its own.

A division can be retained when it reaches consensus, each resulting group meets the configured minimum sample size (**120 by default**), and the **Robust Bias Ratio** reaches the selected relevance threshold (**BRp = 0.375 by default**). The ratio is the largest absolute difference between matching P10, P50, or P90 values divided by the pooled within-group robust standard deviation. RIpart calculates the effect from all prepared observations in the comparison on the analysis scale. It pools the MAD-based group standard deviations by taking the square root of the sample-size-weighted mean of their squares. RIpart uses the BRp settings as exploratory thresholds for partitioning. The multipliers come from the analytical-bias specifications described by [Fraser et al. (1997)](https://doi.org/10.1177/000456329703400103).

For sex and category pairs, the tables show the Robust Bias Ratio and its **95% bootstrap confidence interval** when estimable. The point estimate is used for the separation decision. See **About RIpart** for the formulas and details of the subsampling rules.

## How to cite RIpart

If you use RIpart in published work, cite the software and report the version used.

> Dias, A. C. *RIpart Shiny — Reference Interval Partitioning* (version 4.4.7) [R Shiny software]. Grupo Lab R. [https://github.com/labrgrupo/RIpart_shiny](https://github.com/labrgrupo/RIpart_shiny)

## Version history

**v4.4.7.** The local edition supports pairwise analysis of a user-selected categorical variable, includes full category splits in the consolidated proposal when enabled, and replaces the files from the previous successful run.

**v4.2.10.** Updated Configuration commands, added a blue gradient progress indicator, and introduced a completion dialog with a standalone HTML download.

## Hosted version, documentation, and support

- Use [RIpart Shiny Connect](https://github.com/labrgrupo/RIpart_shiny_connect) for the hosted edition and its deployment instructions.
- Use the built-in demonstration datasets to explore the application. The **About RIpart** tab describes the methods and lists their references.
- Report reproducible problems through [GitHub Issues](https://github.com/labrgrupo/RIpart_shiny/issues). Include the RIpart version, R version, operating system, and error message. Contact [Alan Carvalho Dias](mailto:alancdias@hotmail.com) or [Grupo Lab R](mailto:labrgrupo@gmail.com).

## License

Developed by Alan Carvalho Dias and Grupo Lab R. Distributed under the [GPL-3.0 license](./LICENSE.txt).

</div>
