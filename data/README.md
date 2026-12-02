# Data

Neither data set is stored in this repository. Before running the script,
place the files below in this folder so that it looks like this:

```
data/
├── BACI_02/
│   ├── BACI_HS02_Y2002_V202601.csv
│   ├── ...
│   ├── BACI_HS02_Y2024_V202601.csv
│   └── product_codes_HS02_V202601.csv
└── HS2002_ISIC_ENCORE_Dependencies.csv
└── TableA1_HS_ISIC_mapping_by_vintage.csv
```

The script stops with a clear message if a file or a year is missing.

## 1. BACI trade data: download from CEPII

The BACI files are too large to be stored in this repository, so download them
from the CEPII website:

1. Go to the BACI page on the CEPII website:
   [https://www.cepii.fr/CEPII/en/bdd_modele/presentation.asp?id=37](https://www.cepii.fr/cepii/en/bdd_modele/bdd_modele.asp).
2. In the **Download** section, download the **HS02** release, **version 202601** (released January 2026).
3. Unzip it and copy the 23 yearly files (`BACI_HS02_Y2002_V202601.csv` to
   `BACI_HS02_Y2024_V202601.csv`) and `product_codes_HS02_V202601.csv` into
   `data/BACI_02/`.

Use version 202601 (January 2026): BACI versions differ slightly, and the article's numbers
come from this one.

- **Columns used:** `t` year, `i` exporter, `j` importer, `k` HS 2002 product
  code (6 digits), `v` value (thousand current USD), `q` quantity (metric tons).
  The script keeps Costa Rica's exports (`i = 188`).
- **Licence:** Etalab Open Licence 2.0 (any use, with credit to BACI and CEPII).
- **Reference:** Gaulier, G. and Zignago, S. (2010). BACI: International Trade
  Database at the Product-Level. The 1994–2007 Version. CEPII Working Paper
  No. 2010-23.

## 2. HS 2002 → ISIC Rev. 4 → ENCORE mapping: available on request

`HS2002_ISIC_ENCORE_Dependencies.csv` is not included in this repository. It
is available from the authors on request.

The file has one row per HS 2002 six-digit product, with its ISIC Rev. 4
activity and that activity's ENCORE materiality rating for 25 ecosystem
services. The ratings come from the **October 2024** version of ENCORE.

- Key columns: `HS_2002_Code`, `ISIC_Rev4_Code`.
- Columns 11–35 hold the 25 ENCORE services, in the order listed in
  `service_names` in the Rmd.
- Ratings: `VH`, `H`, `M`, `L`, `VL`, `N/A` (no dependency) and `ND` (no data).

The script checks this structure before running. The mapping is described in
Section 3 and Appendix A of the paper. ENCORE is developed by Global Canopy,
UNEP FI and UNEP-WCMC (<https://encorenature.org>, DOI 10.34892/dz3x-y059).
