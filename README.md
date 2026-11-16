# Mapping Export Dependency on Ecosystem Services: A BACI-ENCORE Methodology Applied to Costa Rica (2002–2024)

**Gian Luca Vriz, Leander Raes, Juha Siikamaki and Theodor Cojoianu**

This repository holds the working paper and the R Markdown code needed to
reproduce every figure, table and number in the article. The data are not
stored here: see [Data](#data) below. The method links
product-level export data (CEPII BACI, HS 2002) to ENCORE ecosystem-service
dependency ratings through an HS 2002 → ISIC Rev. 4 concordance. It then
summarises each product's dependency in a Consolidated Materiality Rating (CMR)
and tracks the export value-weighted CMR of Costa Rica from 2002 to 2024.

## Contents

```
.
├── Costa_Rica_ENCORE_Article_Reproducibility.Rmd   # reproduces all article results
├── paper/                    # working paper (PDF)
├── data/                     # put the data here (not included, see below)
│   ├── BACI_02/              # BACI HS02 V202601: download from CEPII
│   └── HS2002_ISIC_ENCORE_Dependencies.csv   # mapping: available from the authors on request
├── R/
│   ├── install_packages.R    # installs the R packages used
│   └── check_numbers.R       # compares a new run with the numbers in the article
├── outputs/
│   ├── reference/article_numbers_reference.csv   # every number quoted in the article
│   └── article/              # created when the Rmd is knitted (figures, Table 1, number register)
└── docs/Costa_Rica_ENCORE_Article_Reproducibility.html   # rendered output of the original run
```

## How to reproduce the results

Requirements: R ≥ 4.3 (the article used R 4.5.2), the packages listed in
`R/install_packages.R`, and the two data sets placed in `data/` (see [Data](#data)).

```r
# from the repository root
source("R/install_packages.R")
rmarkdown::render("Costa_Rica_ENCORE_Article_Reproducibility.Rmd")
```

Then check that the run matches the article:

```bash
Rscript R/check_numbers.R
```

Knitting writes:

| Output | Location |
|---|---|
| Figures 1–8 and B1 (PNG and PDF) | `outputs/article/figures/` |
| Table 1 | `outputs/article/Table1_dependency_categories.csv` |
| Every number quoted in the text | `outputs/article/article_numbers.csv` |

The table below maps each article item to its chunk in the Rmd.

| Article item | Section | Chunk |
|---|---|---|
| Data counts (transactions, products, destinations) | 3.1 | `numbers_3_1` |
| Figure 1 — Top 5 products per year | 4.1 | `fig1_top5` |
| Figure 2 — Sectoral composition of exports | 4.1 | `fig2_sector_share` |
| Figure 3 — Diversification (1 − HHI) | 4.1 | `fig3_diversification` |
| Figure 4 — Dependency heatmap, lowest vs highest CMR | 4.2 | `fig4_heatmap` |
| Table 1 — Dependency categories | 4.2 | `table1_categories` |
| Product shares by CMR class | 4.3 | `numbers_cmr_classes` |
| Figure 5 — Export value-weighted CMR | 4.3 | `fig5_cmr_evolution` |
| Figure 6 — Year-over-year change in CMR | 4.3 | `fig6_yoy` |
| Figure 7 — CMR vs diversification | 4.3 | `fig7_correlation` |
| Figure 8 — Contribution by HS chapter and year | 4.4 | `fig8_chapter_heatmap` |
| Figure B1 — CMR excluding cultural services | App. B | `figB1_comparison` |
| Table A1 — HS-to-ISIC mapping breakdown | App. A | not in this repository (produced by the mapping pipeline that builds the ENCORE input file) |

To run the analysis for another country, change `country_code`,
`country_name` and `country_iso3` in the Rmd header.

## Data

The data are not stored in this repository. Two inputs are needed:

1. **BACI trade data (CEPII), HS02, version 202601.** The files are too large
   for GitHub. Download them from the CEPII website,
   <http://www.cepii.fr/CEPII/en/bdd_modele/bdd.asp>, and unzip the 23 yearly
   files (2002–2024) and `product_codes_HS02_V202601.csv` into `data/BACI_02/`.
2. **HS 2002 → ISIC Rev. 4 → ENCORE mapping**
   (`data/HS2002_ISIC_ENCORE_Dependencies.csv`). Available from the authors on
   request.

See [`data/README.md`](data/README.md) for the expected folder layout, file
structure and licences.

## Citation

If you use the code or data, please cite the working paper (see
[`CITATION.cff`](CITATION.cff)) together with the original data sources:

- Gaulier, G. and Zignago, S. (2010). *BACI: International Trade Database at the Product-Level. The 1994–2007 Version.* CEPII Working Paper No. 2010-23.
- ENCORE: Exploring Natural Capital Opportunities, Risks and Exposure. Global Canopy, UNEP FI and UNEP-WCMC. <https://encorenature.org>. DOI: 10.34892/dz3x-y059.

## Licence

The code is released under the MIT licence (see [`LICENSE`](LICENSE)). The
working paper is © the authors. BACI is distributed by CEPII under the Etalab
Open Licence 2.0.
