# Student Success Analytics

An Oracle APEX and machine learning portfolio project exploring academic outcomes at admission and semester checkpoints.

**Developer:** [Sathya K](https://www.linkedin.com/in/sathya-jayendran/) · [GitHub](https://github.com/Sathya97) · [Portfolio](https://sathya97.github.io/Sathya97/)

## Features
- Student records and outcome analysis
- Academic progress visualizations
- Model performance comparison and confusion matrices
- Interactive Oracle Random Forest outcome predictor (Graduate, Enrolled, Dropout)

## Architecture
```mermaid
flowchart LR
 A[Public research dataset] --> B[Oracle Autonomous Database]
 B --> C[Python cross-validation notebook]
 C --> D[Aggregate evaluation tables]
 B --> E[Oracle ML Random Forest]
 D --> F[Oracle APEX dashboards]
 E --> G[APEX outcome predictor]
```

## Evaluation
The supplied Python notebook uses five stratified folds. These are retrospective out-of-fold results, not performance measurements of the deployed Oracle model.

| Checkpoint | Macro F1 | Dropout recall |
|---|---:|---:|
| Majority | 0.222 | 0.0% |
| Admission | 0.386 | 44.5% |
| Semester 1 | 0.585 | 72.0% |
| Semester 2 | 0.647 | 73.2% |

![Evaluation results](docs/Results.png)

## Installation
1. Use a fresh Oracle schema with Oracle Machine Learning privileges and an APEX workspace mapped to it. Run `database/01_schema.sql` in SQL Scripts. This schema is reconstructed from CSV headers, not the original DDL.
2. Load the four `data/SS_*.csv` files into their corresponding existing tables using Data Workshop or Database Actions. Preserve uppercase headers and numeric types. Expected counts: students 4424, progress 11, metrics 8, confusion 72.
3. Run `database/02_train_model.sql` once. This is a reconstructed recipe using the exported settings and eight first-semester/admission features. It trains on all supplied records for demonstration; the original training subset and fitted model were not exported. Oracle compatibility and identical predictions are not verified.
4. Import `apex/f100.sql` through App Builder > Import, choose the new parsing schema and an unused application ID. The source export is APEX 26.2.2; use a compatible release. The original checksum salt was omitted for publication safety; validate import and session protection before deployment. Do not overwrite an existing app.
5. Run the app privately and verify reports and prediction outputs. A public live URL was not supplied in the available files; add only an approved demo URL. Review authentication and access controls before sharing.

## Reproduce the Python evaluation
Copy `notebooks/Student_Success.ipynb`, `data/SS_STUDENTS.csv` and `data/SS_PROGRESS.csv` into one working directory. Install `requirements.txt` and run the notebook in Jupyter. See `docs/START_HERE.md` for original instructions.

## Data and attribution
The student records are a reduced, renamed extract of Realinho et al. (2021), [Predict Students’ Dropout and Academic Success](https://doi.org/10.24432/C5MC89), UCI, CC BY 4.0. Progress aggregates are adapted from Persistfolio, [Student Success: From Enrolment to Graduation](https://www.kaggle.com/datasets/persistfolioteam/student-success-enrolment-to-graduation), student-success-2026-12-r1, CC BY 4.0. See the preserved source notice and licence in `docs/`. No institutional student records are intended for publication; confirm provenance before making the repository public. No new blanket software licence has been assigned.

## Limitations and responsible use
Single-institution retrospective data from Portugal; no prospective or external validation, no established warning lead time, and no evidence of causal effects. Predictions are not grounds for punitive or automated academic decisions. Oracle deployment has not been tested in this packaging environment. The exported APEX file contains original workspace metadata; review before public release.
