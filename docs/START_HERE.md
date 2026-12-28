# Student success | Oracle Academy pilot

**First question**  
How much does knowing the first semester's academic results improve classification of end-of-programme status over admission data alone?

## Run in the WORKSHOP account

1. Sign into Database Actions as **WORKSHOP**. Choose **Data Studio → Data Load → Load Data → Local File**. Load `SS_STUDENTS.csv` into a new table named `SS_STUDENTS`. Use the first row as column names, a comma delimiter and a decimal point. Choose NUMBER for every column except OUTCOME (VARCHAR2). Keep the original uppercase names. Check for zero rejected rows. If you already have a table with this name, use a fresh schema or rename the import and adjust the notebook. Do not replace existing work.
2. Load `SS_PROGRESS.csv` as `SS_PROGRESS`. Use text for PERIOD_KEY, PROGRESS_GROUP and OUTCOME. The rest should be numeric. Verify 11 rows. Run queries 1 and 2 from `Dashboard.sql` separately in the SQL worksheet. Confirm 4,424 records and three zero differences.
3. Open **Development → Machine Learning → Open → Notebooks → Import → File**. Select `Student_Success.ipynb`. The first two inputs are sufficient. Run the Python paragraphs in order. In Oracle, if needed, select the Python interpreter or put a single `%python` at the top of the paragraph. Keep WRITE_ORACLE false for the first run. The notebook reads the current user's tables via OML4Py. This demonstration fits scikit-learn in Python.
4. For the dashboard, choose **one** route. Either load `SS_METRICS.csv` (8 rows) and `SS_CONFUSION.csv` (72 rows) under their uppercase file stems, or have the notebook write them by changing WRITE_ORACLE to True and running the export paragraph once in a schema where both tables are absent. The output tables contain only group results. Keep stage numbers, counts and scores numeric. The two cohorts overlap, so never add their totals.
5. In an Oracle APEX workspace mapped to the same schema, create a private application with a blank page. Add chart regions for queries 3 and 4, and read-only report regions for 5 and 6. Use SQL Query as the source and omit the trailing semicolon. For a grouped bar chart, add one series for each term. Keep authentication enabled. No public student directory or row-level export is needed. If your APEX workspace is separate, import only the three aggregate tables there. The SQL is a set of region sources, not an APEX application export.

If you only want the dashboard, skip the individual table, notebook and first two checks. Load SS_PROGRESS, SS_METRICS and SS_CONFUSION, then follow step 5.

**Local alternative**  
Open the notebook in Jupyter in this directory, or upload SS_STUDENTS.csv and SS_PROGRESS.csv to Colab alongside the notebook. The Python code automatically uses these files when present. Local execution writes updated aggregate CSVs, so work in a copy to preserve the original run. Tested locally with Python 3.12, pandas 2.2.3 and scikit-learn 1.8.0. NumPy and Matplotlib are also required. Scores may vary slightly with library versions. The Oracle connection, SQL dialect and APEX deployment still require verification on your instance.

## Read the first results

| Data available | Macro F1 | Recall for dropout | Dropout average precision |
|---|---:|---:|---:|
| Majority class baseline | 0.222 | 0.0% | 0.321 |
| Admission | 0.386 | 44.5% | 0.468 |
| Semester 1 | 0.585 | 72.0% | 0.790 |
| Semester 2 | 0.647 | 73.2% | 0.842 |

The larger gain came after semester 1. Its model correctly identified 1,023 of the 1,421 recorded dropouts. It also assigned the dropout label to 463 students whose actual status was enrolled or graduate. Of 794 students still enrolled, it correctly classified just 123. A useful next experiment is to compare a class-weighted model using nested validation, measuring both enrolled recall and false alerts.

The model uses five stratified folds and no random row key as a feature. No dated withdrawal field identifies who was still attending at each checkpoint. The later models could be detecting departures already reflected in the data. These results cannot establish warning lead time, causal effects of mentoring or performance at PSG iTech. A valid early-warning study would need dated student status, a defined future outcome horizon and later cohorts for validation.

## Data and attribution

- [Student Success: From Enrolment to Graduation](https://www.kaggle.com/datasets/persistfolioteam/student-success-enrolment-to-graduation), Persistfolio, student-success-2026-12-r1, CC BY 4.0. The original archive's manifest was verified. Kaggle_inventory.csv records the dimensions of all five CSVs. SS_PROGRESS is an extract of the Portugal group table with shortened column names. It contains three overall outcome counts and eight published dropout rates by progress. No withheld counts were reconstructed. The progress categories exclude students who enrolled in no units, leaving 4,244 records in term one and 4,244 in term two. Each row uses its own group size. Overall counts include all 4,424. The US and Canadian tables were excluded from training.
- [Predict Students' Dropout and Academic Success](https://doi.org/10.24432/C5MC89), Realinho, V., Vieira Martins, M., Machado, J., & Baptista, L. (2021), UCI Machine Learning Repository, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). SS_STUDENTS is a reduced and renamed extract of the original data.csv for one institution. RECORD_NO is an artificial row number for sorting. OUTCOME comes from Target. COURSE_ID, CHOICE_NO, PRIOR_GRADE and ENTRY_GRADE come from Course, Application order, Previous qualification (grade) and Admission grade. S1 and S2 mark the two semesters. UNITS, PASSED, GRADE and EVALS correspond to units enrolled, units approved, grade and evaluations. No claim of endorsement is made.
- These two sources describe the same Portuguese cohort. Matching their totals checks the import only. It provides no independent validation.

[Oracle data loading](https://docs.oracle.com/en/cloud/paas/autonomous-database/data-studio-classic/load-data-from-files.html) · [Oracle ML notebooks](https://docs.oracle.com/en/database/oracle/machine-learning/oml-notebooks/omlug/get-started-oml-notebooks-data-analysis-and-data-visualization.html)
