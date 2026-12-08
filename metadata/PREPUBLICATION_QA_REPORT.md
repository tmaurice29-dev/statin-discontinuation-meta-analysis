# Prepublication repository audit (8 December 2026)

**Status: review draft, not suitable for final DOI publication without the outstanding checks below.**

## Verified in this audit

- ZIP source archive successfully decompressed without a CRC error.
- `data/VerifiedWorkbook.xlsx` is byte-identical to the uploaded verified workbook (SHA-256 verified).
- Study master contains 47 distinct report IDs; the verified workbook distinguishes 46 study populations.
- 47 overall risk-of-bias records agree with the report IDs. Observational totals: Moderate 6, Serious 38, Critical 1; randomized trials: Some concerns 2.
- Six frozen model summary rows; original data values and figures were not re-estimated.
- All 241 original dictionary column descriptions were restored. Every column across the 16 extracted data CSVs is covered.
- The manifest includes a SHA-256 digest for each public deposit file, excluding the manifest itself.

## Prior to public release

1. **Creators and rights:** approve the coauthor/creator list, contributions and license (not yet recorded). Do not treat publication as authorized yet.
2. **Figures and labels:** compare main Figures 1–5 and S1–S3 directly against the version of the final manuscript to be published. Figure S3 was replaced to align with 6/38/1 risk-of-bias judgments, but the other figure files are frozen older outputs.
3. **Formula caches:** the unchanged verified workbook has 200 formula cells with no saved cached values. In Excel these may recalculate on opening; numerical readers with `data_only` return blanks. Preserve this original and rely on CSV values for published frozen data unless a separately verified recalculated copy is prepared.
4. **Reproducibility:** `verify_dataset.R` checks archived row counts and labels only. It is not the original model-fitting pipeline. To claim full analytic reproducibility, deposit the actual R fitting scripts with package/session versions, settings and checks against the six frozen model results.
5. **Search record provenance:** PubMed-only preliminary retrieval is not independently completed screening. Its 7,496 unique records differ from cross-database screening totals and do not cover the September update. The exact historical search syntax is unavailable.
6. **Extracted data vs source publications:** ensure sample sizes, comparator descriptions, confidence levels, and labels agree with primary articles, particularly studies reported in multiple publications. No primary-study re-extraction was undertaken during this packaging audit.
7. **Data dictionary and metadata:** now restored, but author list, license, version number, final title, and eventual journal citation/DOI must be completed at deposition.
8. **Copyright:** copyrighted article PDFs and abstracts have intentionally not been included in this package. Bibliographic metadata are included for traceability.

No study-level effect estimates, weights, pooled results, confidence intervals or heterogeneity statistics were changed by this audit.
