# LSMS-ISA Harmonised Dataset on Agricultural Productivity and Welfare

## Attribution

This repository contains a modified version of the Stata pipeline originally developed by the World Bank LSMS-ISA team:

> Adinolfi, C., Aguilar, A., Aiken, E., Bhatt, P., Guglielmi, S., Kovarik, K., & Pape, U. (2024).
> *LSMS-ISA Harmonised Dataset on Agricultural Productivity and Welfare* (v2.0).
> World Bank. https://github.com/lsms-worldbank/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare

The original code is released under the [World Bank Master Community License Agreement](https://github.com/lsms-worldbank/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/blob/main/LICENSE).
Not all changes relative to the original v2.0 release have been tracked in this repository's commit history.

## Modifications

Changes made to the original pipeline include:

- **Bug fixes** to enable end-to-end execution of `MASTER.do`:
  - `MWI_IHPS1.do`, `MWI_IHPS2.do`: Fixed rental variable generation for waves where `ag_d11a/b/c/d` and `ag_d19a/b/c/d` do not exist in the IHPS input data; wrapped in `capture confirm variable` guards
  - `UGA_UNPS1.do`, `UGA_UNPS1_S2.do`, `UGA_UNPS2.do`, `UGA_UNPS2_S2.do`: Fixed `wbopendata` CPI extraction (`keep fp_cpi_totl`) to handle API response schema changes
  - `UGA_UNPS1.do`, `UGA_UNPS1_S2.do`: Fixed case-sensitive variable rename (`A2aq2` → `A2bq2`) in the plot rental section
- **Path updates** in `MASTER.do` to reflect local directory structure

## Pipeline Overview

The pipeline harmonises Living Standards Measurement Study – Integrated Surveys on Agriculture (LSMS-ISA) data from seven Sub-Saharan African countries across multiple survey waves:

| Country | Survey | Waves |
|---------|--------|-------|
| Ethiopia (ETH) | ESS | 5 waves (2011–2021) |
| Malawi (MWI) | IHPS | 4 waves (2010–2019) |
| Mali (MLI) | EACI | 2 waves (2014, 2017) |
| Niger (NER) | ECVMA | 2 waves (2011, 2014) |
| Nigeria (NGA) | GHS | 5 waves (2010–2023) |
| Tanzania (TZA) | NPS | 7 waves (2008–2019) |
| Uganda (UGA) | UNPS | 14 season-waves (2009–2019) |

Output datasets are at four levels: plot-crop, plot, household, and individual.

## Requirements

- Stata (MP or SE recommended; `set maxvar 10000` required)
- Input data from the [World Bank Microdata Library](https://microdata.worldbank.org/) (not included)
- Internet access for `wbopendata` (CPI/exchange rate download)

## Usage

Set the four global paths at the top of `MASTER.do` to match your local directory structure, then run:

```stata
do "path/to/MASTER.do"
```
