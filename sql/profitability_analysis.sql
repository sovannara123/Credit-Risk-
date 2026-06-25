-- ============================================================================
-- Script: profitability_analysis.sql
-- Purpose: Calculate Net Profit and Risk-Adjusted Return by Grade
-- ============================================================================

SELECT 
    grade,
    COUNT(*) AS total_loans,
    SUM(loan_amount) AS total_funded_amount,
    
    -- Total Interest Earned (from non-defaulted loans)
    ROUND(SUM(CASE WHEN loan_status <> 'charged off' THEN loan_amount * (int_rate / 100.0) ELSE 0 END)::numeric, 2) AS total_interest_earned,
    
    -- Total Principal Lost (from defaulted loans)
    ROUND(SUM(CASE WHEN loan_status = 'charged off' THEN loan_amount ELSE 0 END)::numeric, 2) AS total_principal_losses,
    
    -- Net Profit Calculation
    ROUND(
        SUM(CASE WHEN loan_status <> 'charged off' THEN loan_amount * (int_rate / 100.0) ELSE 0 END)::numeric - 
        SUM(CASE WHEN loan_status = 'charged off' THEN loan_amount ELSE 0 END)::numeric, 
        2
    ) AS net_profit,
    -- Risk-Adjusted Return Rate (%)
    ROUND(
        100.0 * (
            SUM(CASE WHEN loan_status <> 'charged off' THEN loan_amount * (int_rate / 100.0) ELSE 0 END)::numeric - 
            SUM(CASE WHEN loan_status = 'charged off' THEN loan_amount ELSE 0 END)::numeric
        ) / SUM(loan_amount), 
        2
    ) AS net_profit_rate

FROM loan_performance
GROUP BY grade
ORDER BY net_profit_rate DESC;