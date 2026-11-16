# Compare the numbers produced by a new run with those reported in the article.
#
# Usage, from the repository root, after knitting the Rmd:
#   Rscript R/check_numbers.R
#
# Reference: outputs/reference/article_numbers_reference.csv (from the run
# that produced the article). New run: outputs/article/article_numbers.csv.

ref <- read.csv("outputs/reference/article_numbers_reference.csv",
                colClasses = "character", check.names = FALSE)
new_file <- "outputs/article/article_numbers.csv"
if (!file.exists(new_file)) stop("Knit the Rmd first: ", new_file, " not found.")
new <- read.csv(new_file, colClasses = "character", check.names = FALSE)

key <- function(d) paste(d$Section, d$Quantity, sep = " | ")
m <- merge(
  data.frame(key = key(ref), reference = ref$Value),
  data.frame(key = key(new), new_run = new$Value),
  by = "key", all = TRUE, sort = FALSE
)
m$match <- !is.na(m$reference) & !is.na(m$new_run) & m$reference == m$new_run

cat(sprintf("%d of %d numbers match the article.\n", sum(m$match), nrow(m)))
if (!all(m$match)) {
  cat("\nDifferences:\n")
  print(m[!m$match, ], row.names = FALSE, right = FALSE)
  quit(status = 1)
}
