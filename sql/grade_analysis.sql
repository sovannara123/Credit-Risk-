-- ============================================================================
-- Script: grade_analysis.sql
-- Purpose: Analyze default risk and volume across different credit grades
-- ============================================================================

SELECT 
    grade,
    COUNT(*) AS total_loans,
    SUM(loan_amount) AS total_funded_amount,
    
    -- Default Volume
    SUM(CASE WHEN loan_status = 'charged off' THEN 1 ELSE 0 END) AS defaulted_loans,
    
    -- Default Rate per Grade
    ROUND(
        SUM(CASE WHEN loan_status = 'charged off' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 
        2
    ) AS default_rate_pct,
    
    -- Average Interest Rate per Grade (Checking for risk-based pricing)
    ROUND(AVG(int_rate)::numeric, 2) AS avg_interest_rate_pct

FROM loan_performance
GROUP BY grade
ORDER BY grade;    