# ==============================================================================
# Health Informatics, Multi-Omics & Clinical AI — Master R Package Setup
# ==============================================================================

# 1. Install BiocManager if missing
if (!requireNamespace("BiocManager", quietly = TRUE)) {
  install.packages("BiocManager")
}

# 2. CRAN Packages (Clinical Stats, Epidemiology, Survival, LASSO, Networks)
cran_pkgs <- c(
  "tidyverse", "survival", "survminer", "gtsummary",
  "mice", "lme4", "qgcomp", "glmnet", "WGCNA", "qqman", "pROC"
)

missing_cran <- cran_pkgs[!cran_pkgs %in% installed.packages()[, "Package"]]
if (length(missing_cran) > 0) {
  install.packages(missing_cran, dependencies = TRUE)
}

# 3. Bioconductor Dependencies & Core Multi-Omics / Microbiome / RNA-seq Packages
bioc_pkgs <- c(
  "impute", "preprocessCore", "GO.db", "AnnotationDbi",
  "phyloseq", "microbiome", "Maaslin2", "ANCOMBC",
  "DESeq2", "limma", "edgeR", "minfi",
  "clusterProfiler", "org.Hs.eg.db", "mixOmics", "MOFA2",
  "curatedMetagenomicData"
)

missing_bioc <- bioc_pkgs[!bioc_pkgs %in% installed.packages()[, "Package"]]
if (length(missing_bioc) > 0) {
  BiocManager::install(missing_bioc, update = FALSE, ask = FALSE)
}

# 4. Verify All Packages Load Cleanly (Returns character(0) if 100% ready)
all_pkgs <- c(cran_pkgs, bioc_pkgs)
still_missing <- all_pkgs[!sapply(all_pkgs, requireNamespace, quietly = TRUE)]
print(still_missing)
