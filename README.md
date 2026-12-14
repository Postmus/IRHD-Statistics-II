# Statistics II

The Quarto website contains the Week 1 R lab for Interdisciplinary Research in Health Dynamics. Both datasets are simulated. Only materials intended for students belong in this repository. The paired lab answers are student resources. Keep graded assignment solutions and student work outside this project.

## Build and preview

Install Quarto, R (4.1 or later), the R packages ggplot2, dplyr, knitr and rmarkdown, and a TeX distribution with XeLaTeX. TinyTeX with the Quarto PDF packages and fancyhdr works for the worksheet.

```sh
quarto render
quarto preview
```

Open `_site/index.html` to view the rendered site locally. The source and built site use relative links. Publish the contents of `_site/` when ready. The generated site stays out of version control.

## Edit Week 1

Edit `_week-1.qmd` for all teaching content. Both page wrappers include this file. Keep numbered questions in their own important callouts and answers in blocks conditional on `solutions`. Students create their own R script and copy code from the worksheet. The setup section shows how to use pak. The answer sheet runs the analysis blocks and includes results and figures. The package installation commands are for students to run locally and are skipped in builds and tests.

Rebuild all formats after an edit. Run `Rscript tools/check.R` after rendering to verify the CSV downloads and run the worksheet blocks in order.

The jump data contain one height in centimetres per athlete. The trial data contain one change score per runner, calculated as baseline time minus follow-up time in seconds. The 35 cm mean and 6 cm SD are parameters for the repeated-sampling exercise. The observed study is analysed separately.
