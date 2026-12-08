# Validation only. NOT the original R meta-analysis pipeline.
# Usage (from the root of the unpacked dataset): Rscript code/verify_dataset.R
options(stringsAsFactors = FALSE)
read_data <- function(name) read.csv(file.path('data',name), check.names=FALSE, stringsAsFactors=FALSE, na.strings=c(''))
master <- read_data('study_master_47_reports.csv')
rob <- read_data('overall_risk_of_bias.csv')
models <- read_data('frozen_model_results.csv')
stopifnot(nrow(master)==47L, length(unique(master[['Study ID']]))==47L)
stopifnot(nrow(rob)==47L, setequal(master[['Study ID']], rob[['Study ID']]))
expected <- c('Moderate'=6L,'Serious'=38L,'Critical'=1L,'Some concerns'=2L)
actual <- table(rob[['Overall judgment']])
stopifnot(all(names(expected) %in% names(actual)),
          identical(as.integer(actual[names(expected)]),as.integer(expected)))
stopifnot(nrow(models)==6L)
stopifnot(all(models[['95% CI low']] < models[['Pooled effect']] &
              models[['Pooled effect']] < models[['95% CI high']]))
cat('PASS: 47 reports; 47 risk-of-bias judgments; 6 frozen model summaries.\n')
cat('IMPORTANT: this script validates archived values; it does not refit REML/Hartung-Knapp models.\n')
