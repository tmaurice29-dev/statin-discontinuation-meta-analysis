# Statin discontinuation: repository dataset (v1.2 review draft)

**Status: local draft, not yet publicly deposited. No DOI assigned.**

This review-draft package supports *Clinical Context, Comparator Choice, and Cardiovascular Outcomes After Statin Discontinuation: A Systematic Review and Meta-Analysis* (working manuscript title). It contains extracted aggregate estimates and frozen models for **47 reports representing 46 unique study populations**. This is study-level evidence, **not participant-level data**.

## Content

- `data/VerifiedWorkbook.xlsx`: exact copy of the author-provided verified workbook. Its frozen models and source fields have not been edited.
- `data/*.csv`: source-aligned extracts from the earlier repository draft, including pooled analyses, study-level outcome estimates, GRADE and risk-of-bias assessments.
- `screening_audit/pubmed_unique_records_PRELIMINARY.csv`: **7,496 unique PubMed records** with bibliographic identifiers, search memberships and machine-generated preliminary categories. This is **NOT** a record of final screening decisions.
- `screening_audit/pubmed_duplicate_audit.csv`: **11,558** retrieval instances with deduplication provenance.
- `screening_audit/pubmed_search_log.csv`: July 2026 PubMed search-stream audit. Verbatim Boolean expressions are not preserved.
- `figures/main/Figure_1.pdf` through `Figure_5.pdf`: main figures from the later JCL submission package, including the corrected 6/38/1 distribution in Figure 5.
- `figures/supplement/Figure_S1_Randomized_Evidence.pdf` and `Figure_S2_Other_Outcomes.pdf`: prior frozen supplementary figures.
- `figures/supplement/Figure_S3_Study_Level_ROB_CORRECTED.*`: regenerated directly from `VerifiedWorkbook.xlsx`, `ROB Overall Final`, to replace an older superseded S3 version.
- `code/verify_dataset.R`: available validation/check script. It is NOT the original full analysis code and cannot reproduce all statistical models.
- `metadata/`: dataset metadata draft, data dictionary, independent QA audit, and SHA-256 file manifest.

## Screening data cautions

The attached PubMed verification workbook is a **retrieval/deduplication and preliminary categorization file**. Its Summary worksheet reports **zero final consensus decisions** and its record-level independent reviewer decisions are not populated. The record count and machine categories must not be substituted for the final review's PRISMA screening numbers. The source workbook was kept unchanged outside the public deposit; its abstract and full author/MeSH text are not redistributed in this archive.

The PubMed-only retrieval has **11,558** raw records and **7,496** unique PubMed records, and does not describe all five databases or the September update. The historical cross-database PRISMA records were assembled separately and are not independently reproducible from this PubMed file alone.

## Data interpretation

Effect estimates, CIs and pooled summaries are copied from the verified dataset; public outputs must distinguish descriptive figure precision weights from genuine meta-analytic weights. Hazard ratios, risk ratios, odds ratios, subdistribution hazard ratios, and risk differences must not be treated as equivalent measures. Clinical contexts and comparator definitions determine eligibility for pooling.

The source `.xlsx` contains 200 formula cells whose cached results are empty in its OOXML representation; spreadsheet programs may recalculate these on opening, but read-only parsers may return blanks. Original formulas have been preserved unchanged. Use the extracted CSV files as machine-readable frozen values, not as evidence of independent reanalysis.

The file `data/frozen_model_results.csv` is the stored model output. The R script is a consistency checker only; do not claim this package provides complete rerunnable R model code until the actual scripts are deposited.

## Provenance and ethical release

Public release is subject to agreement by all contributors and verification that the extracted data, screening classifications and included figures may be redistributed. No copyrighted article PDFs are included. Choose a suitable license when making the deposit. A permanent DOI should be added to the final manuscript only after public release or DOI reservation.

## Limits of validation and search provenance

The historical July 2026 cross-database PRISMA identification count cannot be reconstructed exactly from the surviving search exports; the PubMed screening audit in this archive is not a replacement for the full PRISMA screening history. No original exact Boolean search strings are preserved. The figures have been supplied from the previous manuscript submission and the corrected S3 is derived from the workbook, but the entire figure set has not been computationally rebuilt against primary studies in this release. Any inconsistencies discovered during final manuscript comparison must be corrected before public release.

## Reuse

Any license selection requires author approval. No license is granted by this draft ZIP alone; use Zenodo deposit settings to choose a license for the final release. Data were extracted from published reports; cite the original studies when reusing their measurements.
