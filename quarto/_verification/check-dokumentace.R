# Checks the author documentation in docs/ against the book sources.
# Run from the project root: Rscript --vanilla quarto/_verification/check-dokumentace.R
# Every section, figure or table id named in the glossary and in the map must exist in the
# chapters, every "Lxx · id" pair must point to that lesson, and the map must describe every
# lesson up to the last one it covers. Chapters newer than the map are reported, not failed,
# so a chapter and the documentation can be prepared in separate branches.

stopifnot(isTRUE(l10n_info()[["UTF-8"]]))

glossary_file <- "docs/terminologie.md"
map_file <- "docs/mapa_ucebnice.md"
stopifnot(file.exists(glossary_file), file.exists(map_file))

chapter_files <- c("index.qmd", sort(list.files("quarto", pattern = "^lekce_[0-9]{2}\\.qmd$",
                                                full.names = TRUE)))
read_utf8 <- function(file) readLines(file, encoding = "UTF-8", warn = FALSE)

# Ids defined in a source file: {#id} on headings, tables and divs, and figure chunk labels.
ids_in <- function(file) {
  text <- read_utf8(file)
  braces <- unlist(regmatches(text, gregexpr("\\{#[A-Za-z0-9_-]+", text)))
  labels <- sub("^#\\| label: *", "", grep("^#\\| label: *", text, value = TRUE))
  unique(c(sub("^\\{#", "", braces), labels))
}
defined <- lapply(chapter_files, ids_in)
names(defined) <- chapter_files
all_ids <- unique(unlist(defined))

# Quarto option names that look like ids but are not.
options_not_ids <- c("fig-cap", "fig-alt", "fig-width", "fig-height", "fig-dpi", "fig-align",
                     "tbl-cap", "sec-")
ids_named_in <- function(text) {
  found <- unlist(regmatches(text, gregexpr("\\b(sec|fig|tbl)-[A-Za-z0-9_-]+", text)))
  setdiff(unique(sub("-+$", "", found)), options_not_ids)
}

problems <- character()
for (file in c(glossary_file, map_file)) {
  text <- read_utf8(file)
  missing <- setdiff(ids_named_in(text), all_ids)
  if (length(missing)) {
    problems <- c(problems, paste0(file, ": unknown id ", missing))
  }
  # "L09 · sec-regrese-lm": the id must be defined in that lesson.
  pairs <- unlist(regmatches(text, gregexpr("L[0-9]{2} · [A-Za-z0-9_-]+", text)))
  for (pair in unique(pairs)) {
    lesson <- sub("^L([0-9]{2}).*$", "\\1", pair)
    id <- sub("^L[0-9]{2} · ", "", pair)
    lesson_file <- file.path("quarto", paste0("lekce_", lesson, ".qmd"))
    if (!lesson_file %in% names(defined)) {
      problems <- c(problems, paste0(file, ": ", pair, " names a lesson without a source file"))
    } else if (!id %in% defined[[lesson_file]]) {
      problems <- c(problems, paste0(file, ": ", pair, " is not defined in ", lesson_file))
    }
  }
}

# The map has one "## Lekce NN: ..." section per lesson, without gaps.
map_text <- read_utf8(map_file)
mapped <- sub("^## Lekce ([0-9]{2}).*$", "\\1", grep("^## Lekce [0-9]{2}", map_text, value = TRUE))
book <- read_utf8("_quarto.yml")
in_book <- sub("^.*lekce_([0-9]{2})\\.qmd.*$", "\\1",
               grep("^\\s*- quarto/lekce_[0-9]{2}\\.qmd", book, value = TRUE))
stopifnot(length(mapped) > 0, !anyDuplicated(mapped), length(in_book) > 0)
last_mapped <- max(as.integer(mapped))
expected <- in_book[as.integer(in_book) <= last_mapped]
if (!setequal(mapped, expected)) {
  problems <- c(problems, paste0(map_file, ": lessons in the map (", paste(mapped, collapse = ", "),
                                 ") do not match the book up to lesson ", last_mapped))
}

# Every section id of a mapped lesson appears in the map, so its outline cannot silently go stale.
for (lesson in mapped) {
  lesson_file <- file.path("quarto", paste0("lekce_", lesson, ".qmd"))
  section_ids <- grep("^sec-", defined[[lesson_file]], value = TRUE)
  absent <- section_ids[!vapply(section_ids, function(id) any(grepl(id, map_text, fixed = TRUE)),
                                logical(1))]
  if (length(absent)) {
    problems <- c(problems, paste0(map_file, ": lesson ", lesson, " outline lacks ", absent))
  }
}

if (length(problems)) {
  stop("Documentation check failed:\n", paste0("  - ", problems, collapse = "\n"), call. = FALSE)
}

newer <- setdiff(in_book, mapped)
if (length(newer)) {
  cat("NOTE: chapters not yet described in docs/mapa_ucebnice.md and docs/terminologie.md: lekce ",
      paste(newer, collapse = ", "), ". Add them when the chapter is merged.\n", sep = "")
}
cat("PASS documentation: ", length(ids_named_in(c(read_utf8(glossary_file), map_text))),
    " ids named in the glossary and the map exist, lesson references point to the right chapter, ",
    "and the map outlines lessons ", min(mapped), " to ", max(mapped), ".\n", sep = "")
