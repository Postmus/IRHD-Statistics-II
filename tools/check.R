# Run from the project root after a full Quarto render.
check_lab <- function() {
  files <- c("data/jumps.csv", "data/running.csv")
  stopifnot(all(tools::md5sum(files) == tools::md5sum(file.path("_site", files))))

  # Execute student code in sequence without installing or updating packages.
  lines <- readLines("_week-1.qmd", encoding = "UTF-8")
  starts <- which(lines == "```{r}")
  stops <- which(lines == "```")
  previous <- setwd("_site")
  on.exit(setwd(previous))
  pdf(NULL)
  on.exit(dev.off(), add = TRUE)
  for (start in starts) {
    end <- min(stops[stops > start])
    chunk <- lines[(start + 1):(end - 1)]
    if ("#| eval: false" %in% chunk) next
    eval(parse(text = chunk))
  }

  stopifnot(
    nrow(jumps) == 25, nrow(running) == 100,
    abs(estimate - 36.48) < 1e-8,
    all(round(jump_test$conf.int, 2) == c(34.22, 38.74)),
    sum(studies25$covers) == 948, sum(studies100$covers) == 954,
    all(tests$reject == !tests$covers),
    k == 2, round(exact$p.value, 3) == 0.207,
    all(round(100 * exact$conf.int, 1) == c(1.0, 26.0)),
    all(responders$reached == c(30, 21)),
    round(mean_test$p.value, 4) == 0.0042,
    round(2 * pnorm(-abs(difference / se_test)), 4) == 0.0718
  )
  message("Week 1 files and numerical results verified.")
}
check_lab()
