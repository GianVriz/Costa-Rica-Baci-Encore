# Mapping Export Dependency on Ecosystem Services: A BACI-ENCORE Methodology Applied to Costa Rica (2002–2024)

**Gian Luca Vriz, Leander Raes, Juha Siikamaki and Theodor Cojoianu**

This repository holds the working paper and the R Markdown code needed to
reproduce every figure, table and number in the article. The data are not
stored here: see [Data](#data) below. The method links
product-level export data (CEPII BACI, HS 2002) to ENCORE ecosystem-service
dependency ratings through an HS 2002 → ISIC Rev. 4 concordance. It then
summarises each product's dependency in a Consolidated Materiality Rating (CMR)
and tracks the export value-weighted CMR of Costa Rica from 2002 to 2024.

Website: https://hs-code-isic-encore-website-xvy7.vercel.app

## Contents

```
.
├── Costa_Rica_ENCORE_Article_Reproducibility.Rmd   # reproduces all article results
├── paper/                    # working paper (PDF)
├── data/                     # put the data here (not included, see below)
│   ├── BACI_02/              # BACI HS02 V202601 (January 2026): download from CEPII
│   ├── HS2002_ISIC_ENCORE_Dependencies.csv        # mapping: available from the authors on request
│   └── TableA1_HS_ISIC_mapping_by_vintage.csv     # optional: only needed for Table A.1
├── R/
│   ├── install_packages.R    # installs the R packages used
│   └── check_numbers.R       # compares a new run with the numbers in the article
├── outputs/
│   ├── reference/article_numbers_reference.csv   # every number quoted in the article (173 entries)
│   └── article/              # created when the Rmd is knitted (figures, tables, number register)
└── docs/Costa_Rica_ENCORE_Article_Reproducibility.html   # rendered output of the run behind the article
```

## How to reproduce the results

Requirements: R ≥ 4.3 (the article used R 4.5.2), the packages listed in
`R/install_packages.R`, and the data placed in `data/` (see [Data](#data)).

```r
# from the repository root
source("R/install_packages.R")
rmarkdown::render("Costa_Rica_ENCORE_Article_Reproducibility.Rmd")
```

Then check that the run matches the article:

```bash
Rscript R/check_numbers.R
```

If the optional Table A.1 input is missing, the Rmd skips Table A.1 and
`check_numbers.R` leaves its entries out of the comparison.

Knitting writes:

| Output | Location |
|---|---|
| Figures 1–7, B.1, B.2 and C.1 (PNG and PDF) | `outputs/article/figures/` |
| Table C.1 (dependency categories) | `outputs/article/TableC1_dependency_categories.csv` |
| Share of export value rated High/Very High, by service (Fig. B.2) | `outputs/article/TableB2_high_dependency_share_by_service.csv` |
| Annual series used in the text | `outputs/article/annual_series.csv` |
| Every number quoted in the text | `outputs/article/article_numbers.csv` |

The table below maps each article item to its chunk in the Rmd.

| Article item | Section | Chunk |
|---|---|---|
| Data counts (transactions, products, destinations) | 3.1 | `numbers_3_1` |
| Figure 1 — Top 5 products per year | 4.1 | `fig1_top5` |
| Figure 2 — Sectoral composition of exports | 4.1 | `fig2_sector_share` |
| Figure 3 — Diversification (1 − HHI) | 4.1 | `fig3_diversification` |
| Figure 4 — Dependency heatmap, lowest vs highest CMR | 4.2 | `fig4_heatmap` |
| Product shares by CMR class | 4.3 | `numbers_cmr_classes` |
| Figure 5 — Export value-weighted CMR | 4.3 | `fig5_cmr_evolution` |
| Figure 6 — CMR vs diversification | 4.3 | `fig6_correlation` |
| Figure 6 — Robustness to serial dependence (effective sample size, first differences, block bootstrap) | 4.3 | `fig6_robustness` |
| Figure 7 — Contribution by HS chapter and year | 4.4 | `fig7_chapter_table` |
| Table A.1 — HS-to-ISIC mapping breakdown | App. A | `tableA1_mapping` (reads the optional `data/TableA1_HS_ISIC_mapping_by_vintage.csv`) |
| Figure B.1 — CMR excluding cultural services | App. B | `figB1_comparison` |
| Figure B.2 — CMR vs share of High/Very High dependencies | App. B | `figB2_hvh_share` |
| Table C.1 — Dependency categories | App. C | `tableC1_categories` |
| Figure C.1 — Year-over-year change in CMR | App. C | `figC1_yoy` |
| Remaining year- and service-specific statements; annual series | 4.1–4.4, 5, App. B–C | `paper_crosscheck` |

To run the analysis for another country, change `country_code`,
`country_name` and `iso3` in the Rmd header.

## Data

The data are not stored in this repository. Two inputs are needed, and a third is optional:

1. **BACI trade data (CEPII), HS02, version 202601 (January 2026 release).** The files are too large
   for GitHub. Download them from the CEPII website,
   <https://www.cepii.fr/CEPII/en/bdd_modele/bdd_modele_item.asp?id=37>, and unzip the 23 yearly
   files (2002–2024) and `product_codes_HS02_V202601.csv` into `data/BACI_02/`.
2. **HS 2002 → ISIC Rev. 4 → ENCORE mapping**, built on the October 2024 version of ENCORE
   (`data/HS2002_ISIC_ENCORE_Dependencies.csv`). Available from the authors on
   request.
3. *(Optional)* **Table A.1 input** (`data/TableA1_HS_ISIC_mapping_by_vintage.csv`), written by the
   HS-to-ISIC mapping pipeline that builds the ENCORE input file. Available from the authors on
   request. Without it, everything except Table A.1 runs.

See [`data/README.md`](data/README.md) for the expected folder layout, file
structure and licences.
