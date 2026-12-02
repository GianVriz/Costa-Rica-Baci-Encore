# Install the R packages used by the reproducibility script
# (Costa_Rica_ENCORE_Article_Reproducibility.Rmd).
# Versions used for the article (R 4.5.2): data.table 1.17.8, readr 2.1.5,
# dplyr 1.1.4, tidyr 1.3.1, ggplot2 4.0.1, stringr 1.6.0, tidytext 0.4.3,
# scales 1.4.0, ggnewscale 0.5.2, knitr 1.50, rmarkdown 2.30, tibble 3.3.0.

pkgs <- c("data.table", "readr", "dplyr", "tidyr", "ggplot2", "stringr",
          "tidytext", "scales", "ggnewscale", "knitr", "rmarkdown", "tibble")
missing <- setdiff(pkgs, rownames(installed.packages()))
if (length(missing)) install.packages(missing)
