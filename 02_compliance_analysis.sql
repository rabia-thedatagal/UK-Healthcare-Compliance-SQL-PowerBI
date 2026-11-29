USE uk_locum_compliance;

-- Question 1: Blocked & At-Risk Shift Revenue (£)
SELECT 
    s.shift_status,
    s.block_reason,
    COUNT(s.shift_id) AS total_shifts,
    SUM(s.shift_hours * c.hourly_rate_gbp) AS total_revenue_gbp
FROM shift_placements s
JOIN clinicians c 
    ON s.clinician_id = c.clinician_id
WHERE s.shift_status IN ('Blocked', 'At Risk')
GROUP BY s.shift_status, s.block_reason
ORDER BY total_revenue_gbp DESC;
-- Question 2: 30-Day Compliance Expiry Alerts
SELECT 
    cd.doc_id,
    c.clinician_id,
    cd.doc_type,
    cd.expiry_date,
    DATEDIFF(cd.expiry_date, CURDATE()) AS days_until_expiry,
    CASE 
        WHEN cd.expiry_date < CURDATE() THEN 'Expired'
        WHEN DATEDIFF(cd.expiry_date, CURDATE()) <= 14 THEN 'Urgent (<= 14 Days)'
        WHEN DATEDIFF(cd.expiry_date, CURDATE()) <= 30 THEN 'Warning (15-30 Days)'
        ELSE 'Valid (> 30 Days)'
    END AS expiry_alert_status
FROM compliance_docs cd
JOIN clinicians c 
    ON cd.clinician_id = c.clinician_id
WHERE DATEDIFF(cd.expiry_date, CURDATE()) <= 30
ORDER BY days_until_expiry ASC;
-- Question 3: Onboarding Bottleneck Analysis by Role & Specialty
SELECT 
    role_type,
    specialty,
    COUNT(clinician_id) AS total_clinicians,
    COUNT(onboarding_complete_date) AS completed_onboarding,
    COUNT(CASE WHEN onboarding_complete_date IS NULL THEN 1 END) AS pending_onboarding,
    ROUND(AVG(DATEDIFF(onboarding_complete_date, onboarding_start_date)), 1) AS avg_onboarding_days
FROM clinicians
GROUP BY role_type, specialty
ORDER BY pending_onboarding DESC, avg_onboarding_days DESC ;
-- Question 4: NHS Trust Compliance Risk Ranking
SELECT 
    c.nhs_trust,
    COUNT(s.shift_id) AS total_shifts,
    SUM(CASE WHEN s.shift_status = 'Blocked' THEN 1 ELSE 0 END) AS blocked_shifts,
    SUM(CASE WHEN s.shift_status = 'At Risk' THEN 1 ELSE 0 END) AS at_risk_shifts,
    ROUND(
        100.0 * SUM(CASE WHEN s.shift_status IN ('Blocked', 'At Risk') THEN 1 ELSE 0 END) 
        /COUNT(s.shift_id), 
    1) AS non_compliant_rate_pct,
    ROUND(
        SUM(CASE WHEN s.shift_status IN ('Blocked', 'At Risk') 
            THEN s.shift_hours * c.hourly_rate_gbp ELSE 0 END), 
    2) AS revenue_at_risk_gbp,
    RANK() OVER (
        ORDER BY SUM(CASE WHEN s.shift_status IN ('Blocked', 'At Risk') 
            THEN s.shift_hours * c.hourly_rate_gbp ELSE 0 END) DESC
    ) AS trust_risk_rank
FROM shift_placements s
JOIN clinicians c 
    ON s.clinician_id = c.clinician_id
GROUP BY c.nhs_trust
ORDER BY trust_risk_rank ASC;
-- Question 5: Create SQL Views for Power BI Dashboard
CREATE OR REPLACE VIEW vw_shift_revenue_summary AS
SELECT 
    s.shift_id,
    s.shift_date,
    s.shift_hours,
    s.shift_status,
    COALESCE(s.block_reason, 'None') AS block_reason,
    c.clinician_id,
    c.full_name,
    c.role_type,
    c.specialty,
    c.nhs_trust,
    c.hourly_rate_gbp,
    (s.shift_hours * c.hourly_rate_gbp) AS shift_value_gbp
FROM shift_placements s
JOIN clinicians c ON s.clinician_id = c.clinician_id;
USE uk_locum_compliance;

CREATE OR REPLACE VIEW vw_shift_risk_revenue AS
SELECT 
    s.shift_id,
    s.nhs_trust,
    c.role_type,
    c.specialty,
    s.shift_status,
    s.block_reason,
    s.shift_hours,
    c.hourly_rate_gbp,
    ROUND(s.shift_hours * c.hourly_rate_gbp, 2) AS gross_shift_value_gbp,
    CASE 
        WHEN s.shift_status IN ('Blocked', 'At Risk') 
        THEN ROUND(s.shift_hours * c.hourly_rate_gbp, 2)
        ELSE 0.00 
    END AS revenue_at_risk_gbp
FROM shift_placements s
JOIN clinicians c 
    ON s.clinician_id = c.clinician_id;
    CREATE OR REPLACE VIEW vw_compliance_expiry_alerts AS
SELECT 
    cd.doc_id,
    c.clinician_id,
    c.role_type,
    c.specialty,
    cd.doc_type,
    cd.expiry_date,
    DATEDIFF(cd.expiry_date, CURDATE()) AS days_until_expiry,
    CASE 
        WHEN cd.expiry_date < CURDATE() THEN 'Expired'
        WHEN DATEDIFF(cd.expiry_date, CURDATE()) <= 14 THEN 'Urgent (<= 14 Days)'
        WHEN DATEDIFF(cd.expiry_date, CURDATE()) <= 30 THEN 'Warning (15-30 Days)'
        ELSE 'Valid (> 30 Days)'
    END AS expiry_alert_status
FROM compliance_docs cd
JOIN clinicians c 
    ON cd.clinician_id = c.clinician_id;
    CREATE OR REPLACE VIEW vw_onboarding_bottlenecks AS
SELECT 
    role_type,
    specialty,
    COUNT(*) AS total_clinicians,
    ROUND(AVG(DATEDIFF(onboarding_complete_date, onboarding_start_date)), 1) AS avg_onboarding_days,
    SUM(CASE WHEN onboarding_complete_date IS NULL THEN 1 ELSE 0 END) AS stuck_in_onboarding
FROM clinicians
GROUP BY role_type, specialty;
