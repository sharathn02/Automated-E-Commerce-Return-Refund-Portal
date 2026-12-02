-- Query 1: Proving Automation Potential (Standard vs. Exception Returns)
SELECT 
    CASE 
        WHEN return_reason IN ('Damaged/Defective', 'Wrong Item') 
             OR item_value > 5000 THEN 'Flagged Exception (Manual Review)'
        ELSE 'Standard Return (Auto-Approve Eligible)'
    END AS routing_bucket,
    COUNT(*) AS total_returns,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS pct_of_returns
FROM returns_log
GROUP BY routing_bucket;

-- Query 2: Pinpointing the Refund Turnaround Bottleneck
SELECT 
    ROUND(AVG(qc_passed_date - request_date), 1) AS avg_days_request_to_qc,
    ROUND(AVG(refund_date - qc_passed_date), 1) AS avg_days_qc_to_refund,
    ROUND(AVG(refund_date - request_date), 1) AS total_avg_turnaround_days,
    ROUND(
        SUM(CASE WHEN refund_error_flag = TRUE THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 
        1
    ) AS refund_error_rate_pct
FROM returns_log
WHERE refund_date IS NOT NULL;

-- Query 3: Quantifying Customer Support Burden
SELECT 
    CASE 
        WHEN category IN ('Return Request', 'Refund Status Follow-up') THEN 'Return-Related Tickets'
        ELSE 'All Other Tickets'
    END AS ticket_group,
    COUNT(*) AS ticket_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS pct_of_total_tickets
FROM support_tickets
GROUP BY ticket_group;

