# Run from the project root after a full Quarto render.
check_lab <- function() {
  output <- "docs"
  pages <- c("index.html", "week-1.html", "week-1.pdf", "week-1-answers.html", "search.json")
  stopifnot(file.exists(file.path(output, ".nojekyll")),
            all(file.size(file.path(output, pages)) > 0))
  files <- c("data/jumps.csv", "data/running.csv")
  stopifnot(all(tools::md5sum(files) == tools::md5sum(file.path(output, files))))

  # Run the analysis and worked examples without installing packages.
  lines <- readLines("_week-1.qmd", encoding = "UTF-8")
  starts <- which(lines == "```{r}")
  stops <- which(lines == "```")
  previous <- setwd(output)
  on.exit(setwd(previous))
  pdf(NULL)
  on.exit(dev.off(), add = TRUE)
  # Keep the optional analysis independent of the two CSV files and earlier objects.
  vaccine <- new.env(parent = asNamespace("stats"))
  optional_start <- which(startsWith(lines, "# 5. Optional exercise"))
  stopifnot(length(optional_start) == 1)
  for (start in starts) {
    end <- min(stops[stops > start])
    chunk <- lines[(start + 1):(end - 1)]
    if ("#| eval: false" %in% chunk) next
    if (start > optional_start) {
      eval(parse(text = chunk), envir = vaccine)
    } else if ("p0 <- 0.46" %in% chunk) {
      # Check the adapted test without overwriting the 40% results.
      alternate <- new.env(parent = environment())
      eval(parse(text = chunk), envir = alternate)
    } else {
      eval(parse(text = chunk))
    }
  }

  with(vaccine, {
    check <- prop.test(events, sizes, correct = FALSE)
    stopifnot(
      all(sizes == c(100, 90)), all(events == c(60, 40)),
      round(100 * difference, 1) == 15.6,
      all(round(100 * ci, 1) == c(1.5, 29.6)),
      all(abs(ci - check$conf.int) < 1e-10),
      round(z, 2) == 2.14, round(check$p.value, 3) == 0.032,
      abs(2 * pnorm(-abs(z)) - check$p.value) < 1e-10
    )
  })

  stopifnot(
    nrow(jumps) == 25, nrow(running) == 100,
    abs(estimate - 36.48) < 1e-8,
    all(round(jump_test$conf.int, 2) == c(34.22, 38.74)),
    round(jump_test$p.value, 3) == 0.190,
    round(mean(studies25$margin), 2) == 2.47,
    round(mean(studies100$margin), 2) == 1.19,
    sum(studies25$covers) == 948, sum(studies100$covers) == 954,
    all(tests$reject == !tests$covers),
    sum(tests$reject) == 52,
    identical(first40$sample_id[!first40$covers], c(28L, 29L)),
    sum(reached40) == 7, all(round(100 * ci, 1) == c(10.4, 45.6)),
    p0 == 0.40, ci[1] < p0, p0 < ci[2], round(2 * pnorm(-abs(z)), 3) == 0.221,
    alternate$p0 == 0.46, ci[2] < alternate$p0,
    round(2 * pnorm(-abs(alternate$z)), 3) == 0.071,
    k == 2, sum(reached45) == k, p_high == 0.08,
    all(round(100 * ci_high, 1) == c(-2.6, 18.6)),
    all(round(100 * exact$conf.int, 1) == c(1.0, 26.0)),
    all(responders$reached == c(30, 21)),
    all(gains$runners == 50), round(mean_diff, 2) == 11.40,
    se_diff == 4, round(z_mean, 2) == 2.85,
    all(round(mean_ci, 2) == c(3.56, 19.24)),
    round(2 * pnorm(-abs(z_mean)), 4) == 0.0044,
    all(round(100 * (difference + c(-1, 1) * qnorm(0.975) * se_ci), 2) == c(-1.28, 37.28)),
    round(2 * pnorm(-abs(difference / se_test)), 4) == 0.0718
  )
  message("Week 1 files and numerical results verified.")
}
check_lab()
