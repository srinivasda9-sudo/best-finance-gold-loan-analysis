-- Databricks SQL. These queries use the Best Finance project schema.
-- How much did we lend?
SELECT
    COUNT(DISTINCT loan_id) AS loans,
    SUM(loan_amount) AS disbursement_inr,
    AVG(loan_amount) AS average_loan_inr
FROM best_finance_gold.fact_loan;

-- Which branches accounted for the most disbursement?
WITH totals AS (
    SELECT branch_id, SUM(loan_amount) AS disbursement_inr
    FROM best_finance_gold.fact_loan
    GROUP BY branch_id
)
SELECT
    b.branch_name,
    t.disbursement_inr,
    DENSE_RANK() OVER (ORDER BY t.disbursement_inr DESC) AS disbursement_rank
FROM totals AS t
JOIN best_finance_gold.dim_branch AS b ON t.branch_id = b.branch_id
ORDER BY disbursement_rank, b.branch_name;

-- How many loans did each branch handle per listed employee?
WITH loans AS (
    SELECT branch_id, COUNT(DISTINCT loan_id) AS loan_count
    FROM best_finance_gold.fact_loan
    GROUP BY branch_id
),
employees AS (
    SELECT branch_id, COUNT(DISTINCT employee_id) AS employee_count
    FROM best_finance_gold.dim_employee
    GROUP BY branch_id
)
SELECT
    b.branch_name,
    COALESCE(l.loan_count, 0) AS loans,
    COALESCE(e.employee_count, 0) AS listed_employees,
    ROUND(1.0 * COALESCE(l.loan_count, 0) / NULLIF(e.employee_count, 0), 2) AS loans_per_employee
FROM best_finance_gold.dim_branch AS b
LEFT JOIN loans AS l ON b.branch_id = l.branch_id
LEFT JOIN employees AS e ON b.branch_id = e.branch_id
ORDER BY b.branch_name;
