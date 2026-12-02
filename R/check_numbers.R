# Compare the numbers produced by a new run with those reported in the article.
#
# Usage, from the repository root, after knitting the Rmd:
#   Rscript R/check_numbers.R
#
# Reference: outputs/reference/article_numbers_reference.csv (the number
# register of the run that produced the article; 173 entries).
# New run:   outputs/article/article_numbers.csv (written by the last chunk
# of Costa_Rica_ENCORE_Article_Reproducibility.Rmd).
#
# Every entry is compared as text, exactly as it is printed in the register
# (rounded as in the article). Leading and trailing spaces are ignored.

ref_file <- "outputs/reference/article_numbers_reference.csv"
new_file <- "outputs/article/article_numbers.csv"
if (!file.exists(ref_file)) stop("Reference file not found: ", ref_file)
if (!file.exists(new_file)) stop("Knit the Rmd first: ", new_file, " not found.")

read_register <- function(f) {
  d <- read.csv(f, colClasses = "character", check.names = FALSE,
                strip.white = TRUE, encoding = "UTF-8")
  d$key <- paste(trimws(d$Section), trimws(d$Quantity), sep = " | ")
  d$Value <- trimws(d$Value)
  d
}
ref <- read_register(ref_file)
new <- read_register(new_file)

# Table A1 is optional: the Rmd skips it when data/TableA1_HS_ISIC_mapping_by_vintage.csv
# is missing. In that case its entries are left out of the comparison.
if (!any(startsWith(new$Section, "App.A-"))) {
  n_skip <- sum(startsWith(ref$Section, "App.A-"))
  ref <- ref[!startsWith(ref$Section, "App.A-"), ]
  cat(sprintf("Table A1 was not produced by this run: %d Appendix A entries not compared.\n", n_skip))
}

m <- merge(
  data.frame(key = ref$key, reference = ref$Value),
  data.frame(key = new$key, new_run = new$Value),
  by = "key", all = TRUE, sort = FALSE
)
m$match <- !is.na(m$reference) & !is.na(m$new_run) & m$reference == m$new_run

cat(sprintf("%d of %d numbers match the article.\n", sum(m$match), nrow(m)))

only_ref <- m[is.na(m$new_run), "key"]
only_new <- m[is.na(m$reference), "key"]
differ   <- m[!is.na(m$reference) & !is.na(m$new_run) & !m$match, ]

if (length(only_ref)) {
  cat("\nIn the reference but not produced by the new run:\n")
  cat(paste0("  ", only_ref), sep = "\n")
}
if (length(only_new)) {
  cat("\nProduced by the new run but not in the reference:\n")
  cat(paste0("  ", only_new), sep = "\n")
}
if (nrow(differ)) {
  cat("\nDifferent values:\n")
  print(differ[, c("key", "reference", "new_run")], row.names = FALSE, right = FALSE)
}
if (!all(m$match)) quit(status = 1)
