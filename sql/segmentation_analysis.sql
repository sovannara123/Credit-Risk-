-- ============================================================================
-- Script: segmentation_analysis.sql
-- Purpose: Analyze default drivers (DTI segmentation)
-- ============================================================================
-- ============================================================================
-- Script: segmentation_analysis.sql
-- Purpose: Analyze default drivers (DTI segmentation)
-- ============================================================================

WITH DTI_Segments AS (
    SELECT 
        CASE 
            WHEN dti < 0.1 THEN '1. Low '
            WHEN dti BETWEEN 0.1 AND 0.2 THEN '2. Medium '
            WHEN dti BETWEEN 0.2 AND 0.3 THEN '3. High '
            ELSE '4. Very High ' 
        END AS dti_category,
        loan_status,
        loan_amount
    FROM loan_performance
)

SELECT 
    dti_category,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN loan_status = 'charged off' THEN 1 ELSE 0 END) AS defaulted_loans,
    
    -- Default Rate per DTI Bucket
    ROUND(
        SUM(CASE WHEN loan_status = 'charged off' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 
        2
    ) AS default_rate_pct

FROM DTI_Segments
GROUP BY dti_category
ORDER BY dti_category;