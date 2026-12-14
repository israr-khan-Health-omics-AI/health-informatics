# Reproducible Health Informatics & Multi-Omics Computing Environment

This repository contains reproducible environment setup scripts across **R (RStudio)**, **Python (Conda)**, and **Ubuntu Linux (WSL2)** configured for clinical biostatistics, multi-omics integration, survival modeling, and explainable machine learning.

## Repository Contents
* **`00_Master_R_Setup.R`**: Automated installation and verification of 24 CRAN and Bioconductor packages (`tidyverse`, `survival`, `survminer`, `gtsummary`, `mice`, `lme4`, `qgcomp`, `phyloseq`, `Maaslin2`, `ANCOMBC`, `DESeq2`, `limma`, `edgeR`, `minfi`, `clusterProfiler`, `WGCNA`, `mixOmics`, `MOFA2`, `glmnet`, `qqman`, `TwoSampleMR`, `pROC`).
* **`00_Master_Python_Environment.yml`**: Reproducible Conda environment (`health_ai`, Python 3.11) containing 16 core libraries (`pandas`, `numpy`, `scipy`, `statsmodels`, `matplotlib`, `seaborn`, `scikit-learn`, `xgboost`, `lightgbm`, `shap`, `lifelines`, `scikit-survival`, `torch`, `mofapy2`, `jupyterlab`, `ipykernel`).
* **`00_Master_Ubuntu_Setup.sh`**: UNIX/Linux CLI installation script for genomic and population-level data processing (`git`, `plink1.9`, `samtools`, `bedtools`, `bcftools`, `jq`, `awk`, `sed`, `grep`).

## Quick Usage
* **R:** Run `source("00_Master_R_Setup.R")` in RStudio.
* **Python:** Run `conda env create -f 00_Master_Python_Environment.yml` in Anaconda Prompt.
* **Ubuntu:** Run `bash 00_Master_Ubuntu_Setup.sh` in Ubuntu terminal.
