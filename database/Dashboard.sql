-- Read-only Oracle SQL. Run one SELECT at a time after loading the CSVs.
-- In an APEX region use the SELECT without its trailing semicolon.

-- 1. First import check. Expect 4424 rows, 4424 distinct keys and three labels.
SELECT COUNT(*) AS n_rows, COUNT(DISTINCT record_no) AS n_keys,
       COUNT(DISTINCT outcome) AS n_classes FROM ss_students;

-- 2. Compare the totals without joining any individual to a group rate.
-- Expect all three differences to be zero.
WITH totals AS (
    SELECT outcome, COUNT(*) AS n FROM ss_students GROUP BY outcome
)
SELECT t.outcome, t.n AS uci_students, g.outcome_n AS kaggle_students,
       t.n - g.outcome_n AS difference
FROM totals t JOIN ss_progress g ON g.outcome = t.outcome
WHERE g.period_key = 'all' ORDER BY t.outcome;

-- 3. Chart. Use outcome for labels and students for values.
SELECT outcome, outcome_n AS students
FROM ss_progress WHERE period_key = 'all' ORDER BY outcome_n DESC;

-- 4. Grouped bar chart. Label = progress_group. Values are percentages.
SELECT progress_group,
       MAX(CASE WHEN period_key='first_semester_progress' THEN share_pct END) AS term_one,
       MAX(CASE WHEN period_key='second_semester_progress' THEN share_pct END) AS term_two
FROM ss_progress
WHERE period_key <> 'all' AND outcome = 'Dropout'
GROUP BY progress_group, sort_order ORDER BY sort_order;

-- 5. Model comparison. Only the full cohort, one record per stage.
SELECT stage_name, n_students, ROUND(macro_f1,4) AS macro_f1,
       ROUND(100*dropout_recall,1) AS dropout_recall_pct,
       ROUND(dropout_ap,4) AS dropout_avg_precision, ROUND(dropout_brier,4) AS dropout_brier
FROM ss_metrics WHERE cohort_name='All records' ORDER BY stage_no;

-- 6. Error audit. Rows show the true class. The three prediction columns sum to the total.
SELECT actual_class,
       SUM(CASE WHEN pred_class='Dropout' THEN n_students ELSE 0 END) AS predicted_dropout,
       SUM(CASE WHEN pred_class='Enrolled' THEN n_students ELSE 0 END) AS predicted_enrolled,
       SUM(CASE WHEN pred_class='Graduate' THEN n_students ELSE 0 END) AS predicted_graduate,
       SUM(n_students) AS total_students
FROM ss_confusion
WHERE cohort_name='All records' AND stage_name='Semester 1'
GROUP BY actual_class ORDER BY actual_class;
