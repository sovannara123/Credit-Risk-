-- Calculate portfolio-level KPIs using actual column names
SELECT 
    COUNT(loan_id) AS total_loans,
    SUM(loan_amount) AS total_funded_amount,
    AVG(loan_amount) AS avg_loan_amount,
    -- Calculate overall default rate
    SUM(CASE WHEN loan_status = 'charged off' THEN 1 ELSE 0 END) / CAST(COUNT(loan_id) AS DECIMAL(10,4)) AS overall_default_rate,
    -- Total charged-off principal
    SUM(CASE WHEN loan_status = 'charged off' THEN loan_amount ELSE 0 END) AS total_charge_offs,
    AVG(int_rate) AS avg_interest_rate,
    AVG(dti) AS avg_dti,
    SUM(profit) AS total_portfolio_profit
FROM loan_performance ;