# Optional network check, separate from the offline book render and CI.
lines <- readLines("quarto/lekce_12.qmd", encoding = "UTF-8")
chunk_code <- function(label) {
  start <- grep(paste0("^#\\| label: ", label, "$"), lines)
  end <- start + which(lines[(start + 1):length(lines)] == "```")[1]
  code <- lines[(start + 1):(end - 1)]
  code[!grepl("^#\\|", code)]
}
suppressPackageStartupMessages(library(readr))
suppressPackageStartupMessages(library(stringr))
suppressPackageStartupMessages(library(dplyr))
local_garcia <- read_csv("data/raw/Garcia_v5_2026.csv", locale = locale(decimal_mark = ","),
                         show_col_types = FALSE)
local_videohry <- read_rds("data/clean/videohry.rds")

# Run the exact direct-URL example from the chapter.
eval(parse(text = chunk_code("l12-url-nacteni")))
stopifnot(grepl("/[0-9a-f]{40}/data/raw/Garcia_v5_2026\\.csv$", garcia_url),
          grepl("/[0-9a-f]{40}/data/clean/videohry\\.rds$", videohry_url),
          isTRUE(all.equal(as.data.frame(garcia), as.data.frame(local_garcia))),
          identical(dim(garcia), c(130L, 7L)), max(garcia$sexism) == 7,
          identical(hraci, local_videohry))

# Run the exact download example in a disposable student-project directory.
project_root <- getwd()
dir.create("output/lesson12/student-download", recursive = TRUE, showWarnings = FALSE)
setwd("output/lesson12/student-download")
eval(parse(text = chunk_code("l12-url-download")))
stopifnot(unname(tools::md5sum("data/raw/Garcia_v5_2026.csv")) ==
            unname(tools::md5sum(file.path(project_root, "data/raw/Garcia_v5_2026.csv"))),
          unname(tools::md5sum("data/clean/videohry.rds")) ==
            unname(tools::md5sum(file.path(project_root, "data/clean/videohry.rds"))),
          isTRUE(all.equal(as.data.frame(garcia), as.data.frame(local_garcia))))
setwd(project_root)
cat("PASS: both lesson 12 online examples executed; downloads match the local inputs byte-for-byte.\n")
