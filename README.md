# Descriptive Analysis of Synthetic STRONG Data

**DATA 550 — Data Science Toolkit**  
**Author:** Madhu Bulusu

## Overview

This project uses a synthetic dataset modeled on selected variables from the Study of Transition, Outcomes, and Gender (STRONG). It develops a reproducible descriptive analysis of adult participants, comparing transfeminine (TF) and transmasculine (TM) subgroups.

**All observations are simulated. No actual STRONG participant-level data are included. Results are not findings from the real STRONG study.**

## Objectives

- Describe age at index, study site, race/ethnicity, and administrative sex.
- Create Table 1 comparing TF and TM participant characteristics.
- Create Figure 1 showing age distributions in separate TF and TM panels.

## Project structure

```text
STRONG_Data_Analysis/
├── code/
│   ├── 00_simulate_data.R
│   ├── 01_prepare_data.R
│   ├── 02_make_table1.R
│   └── 03_make_figure1.R
├── data/
│   └── strong_simulated.rds
├── output/                  # Generated files
├── strong_analysis.Rmd
├── Makefile
├── README.md
└── strong_simulation.Rproj
```
## Required Software and Packages

- R
- RStudio (recommended)
- GNU Make
- R packages: `dplyr`, `ggplot2`, `gtsummary`, `rmarkdown`, and `knitr`
- A LaTeX distribution for PDF generation

## How to generate the report

Open a Terminal in the STRONG_Data_Analysis project directory. Make sure the required software and packages listed above are installed before running the commands below.

Then run this in the **Terminal**, not the R Console:

```bash
make all
```

The Makefile generates two versions of the final report:

- **HTML report:** `strong_analysis.html`
- **PDF report:** `strong_analysis.pdf`

Both reports include Table 1 and Figure 1. PDF generation requires a LaTeX distribution.

To rebuild all generated outputs from scratch:

```bash
make clean
make all
```

The Makefile uses the supplied synthetic dataset as input; it does not automatically rerun the simulation.

## Where to find the analysis code

| Component | Code file | Generated output |
| --- | --- | --- |
| Synthetic data generation | `code/00_simulate_data.R` | `data/strong_simulated.rds` |
| Adult sample preparation | `code/01_prepare_data.R` | `output/analysis_data.rds` |
| Table 1: Participant characteristics by TF/TM | `code/02_make_table1.R` | `output/table1.rds` |
| Figure 1: Faceted age distributions | `code/03_make_figure1.R` | `output/figure1.png` |
| Final HTML and PDF reports | `strong_analysis.Rmd` and `Makefile` | `strong_analysis.html`, `strong_analysis.pdf` |

The analysis includes simulated STRONG participants aged 18 years and older who are classified as transfeminine (TF) or transmasculine (TM). Table 1 summarizes age at index (mean and standard deviation) and demographic characteristics (counts and percentages). Figure 1 presents age distributions separately for the TF and TM subgroups.

## Privacy and interpretation

This repository contains only synthetic data modeled on selected variables from the STRONG study. No actual participant-level data are included, and the results should not be interpreted as findings from the real STRONG study.

## Package Management with renv

This project uses the `renv` package to manage R package dependencies and improve reproducibility. The `renv.lock` file records the package versions required to reproduce the analysis.

To restore the package environment after cloning the repository, open a terminal in the project directory and run:

```bash
make install
```

This command runs `renv::restore()` to install the package versions recorded in `renv.lock`.

If packages are added or updated during the analysis, run the following command in R to update the lockfile:

```r
renv::snapshot()
```

The updated `renv.lock` file should be committed and pushed to GitHub so collaborators can restore the same package environment.

## Reproducibility with Docker

This project uses Docker to provide a reproducible environment containing R, required R packages, system dependencies, and LaTeX.

### Docker Hub

https://hub.docker.com/r/madhubulusu9/strong_report

Image: `madhubulusu9/strong_report:v1`

### Build the Docker image locally

With Docker installed and running, execute the following command from the project directory:

```bash
docker build -t strong_report:v1 .
```

### Run the locally built Docker image

```bash
mkdir -p report
docker run --rm -v "$(pwd)/report:/home/rstudio/project/report" strong_report:v1
```

### Generate reports using the published Docker image

For macOS or Linux:

```bash
make docker-run
```

For Windows using Git Bash:

```bash
make docker-run-windows
```

The Makefile automatically creates the report directory, runs the Docker container, and saves the following reports:

- `report/strong_analysis.html`
- `report/strong_analysis.pdf`

Docker and GNU Make are required. No local installation of R, R packages, or LaTeX is needed.

### Verification

Both AMD64 and ARM64 versions of the published Docker image were successfully tested on an Apple Silicon Mac. Both generated the HTML and PDF reports successfully. The Windows-specific Makefile target was syntax-checked but has not been tested on Windows.