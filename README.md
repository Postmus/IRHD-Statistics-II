# Statistics II

The Quarto website contains the Week 1 R lab for Interdisciplinary Research in Health Dynamics. Both datasets are simulated. Only materials intended for students belong in this repository. The paired lab answers are student resources. Keep graded assignment solutions and student work outside this project.

## Build and preview

Install Quarto, R (4.1 or later), the R packages ggplot2, dplyr, knitr and rmarkdown, and a TeX distribution with XeLaTeX. TinyTeX with the Quarto PDF packages and fancyhdr works for the worksheet.

```sh
quarto render
Rscript tools/check.R
```

Open [the rendered homepage](docs/index.html) locally or run `quarto preview` to preview edits. The checks verify the published files and CSV downloads, run the lab code and check the numerical results.

## Publish with GitHub Pages

In [Settings → Pages](https://github.com/Postmus/IRHD-Statistics-II/settings/pages), select **Deploy from a branch**, choose **main** and **/docs**, then save. This is a one-time setting for the [Statistics II website](https://postmus.github.io/IRHD-Statistics-II/).

After editing, run the full render and checks above. Commit the source changes and the complete `docs/` directory together, then push to `main`. GitHub Pages serves the rendered site directly. Quarto copies `.nojekyll` into `docs/` to disable Jekyll processing. Make edits in the source files because the next render replaces the generated files.

## Edit Week 1

Edit `_week-1.qmd` for all teaching content. Both page wrappers include this file. Keep numbered questions in their own important callouts and answers in blocks conditional on `solutions`. Students create their own R script and copy code from the worksheet. The setup section shows how to use pak. The answer sheet runs the analysis blocks and includes results and figures. The package installation commands are for students to run locally and are skipped in builds and tests.

The jump data contain one height in centimetres per athlete. The trial data contain one change score per runner, calculated as baseline time minus follow-up time in seconds. The 35 cm mean and 6 cm SD are parameters for the repeated-sampling exercise. The observed study is analysed separately.
