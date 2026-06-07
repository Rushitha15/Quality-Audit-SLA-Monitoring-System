-- ============================================================
--   QUALITY AUDIT AND SLA MONITORING SYSTEM
--   Author  : Rushitha Ganji
--   Purpose : Track audit records, identify quality exceptions,
--             and monitor SLA compliance
-- ============================================================

-- STEP 1 : CREATED DATABASE AND TABLES
-- ============================================================
CREATE DATABASE IF NOT EXISTS QualityAuditDB;
USE QualityAuditDB;

-- Audit Records Table
CREATE TABLE IF NOT EXISTS audit_records (
    audit_id        INT AUTO_INCREMENT PRIMARY KEY,
    agent_name      VARCHAR(100)    NOT NULL,
    audit_date      DATE            NOT NULL,
    audit_type      VARCHAR(50)     NOT NULL,   -- e.g. Call, Email, Chat, Back-Office
    quality_score   DECIMAL(5,2)    NOT NULL,   -- Score out of 100
    is_escalated    BOOLEAN         DEFAULT FALSE,
    comments        VARCHAR(255)
);

-- SLA Monitoring Table
CREATE TABLE IF NOT EXISTS sla_records (
    sla_id              INT AUTO_INCREMENT PRIMARY KEY,
    audit_id            INT             NOT NULL,
    agent_name          VARCHAR(100)    NOT NULL,
    case_type           VARCHAR(50)     NOT NULL,
    resolution_time_hrs DECIMAL(6,2)   NOT NULL,   -- Actual time taken (hours)
    sla_limit_hrs       DECIMAL(6,2)   NOT NULL,   -- Allowed SLA limit (hours)
    sla_status          VARCHAR(20)     GENERATED ALWAYS AS (
                            IF(resolution_time_hrs <= sla_limit_hrs, 'Met', 'Violated')
                        ) STORED,
    FOREIGN KEY (audit_id) REFERENCES audit_records(audit_id)
);


-- STEP 2 : INSERTED THE SAMPLE DATA
-- ============================================================
INSERT INTO audit_records (agent_name, audit_date, audit_type, quality_score, is_escalated, comments) VALUES
('Ravi Kumar',      '2024-01-05', 'Call',          88.00, FALSE, 'Good communication'),
('Priya Sharma',    '2024-01-06', 'Email',         72.50, FALSE, 'Minor formatting issues'),
('Ankit Verma',     '2024-01-07', 'Chat',          55.00, TRUE,  'Missed key policy steps'),
('Sneha Patel',     '2024-01-08', 'Back-Office',   91.00, FALSE, 'Excellent accuracy'),
('Ravi Kumar',      '2024-01-09', 'Call',          60.00, TRUE,  'Customer dissatisfied'),
('Pooja Nair',      '2024-01-10', 'Email',         83.50, FALSE, 'Well structured response'),
('Ankit Verma',     '2024-01-11', 'Call',          49.00, TRUE,  'SLA breached, tone issue'),
('Mehul Joshi',     '2024-01-12', 'Chat',          78.00, FALSE, 'Average performance'),
('Sneha Patel',     '2024-01-13', 'Back-Office',   95.00, FALSE, 'Top performer'),
('Priya Sharma',    '2024-01-14', 'Call',          66.00, FALSE, 'Needs improvement on hold time'),
('Pooja Nair',      '2024-01-15', 'Chat',          52.00, TRUE,  'Incorrect resolution provided'),
('Mehul Joshi',     '2024-01-16', 'Email',         88.50, FALSE, 'Clear and concise'),
('Ravi Kumar',      '2024-01-17', 'Back-Office',   74.00, FALSE, 'Minor data entry errors'),
('Ankit Verma',     '2024-01-18', 'Email',         58.00, TRUE,  'Policy not followed'),
('Sneha Patel',     '2024-01-19', 'Call',          89.00, FALSE, 'Empathetic and accurate');

INSERT INTO sla_records (audit_id, agent_name, case_type, resolution_time_hrs, sla_limit_hrs) VALUES
(1,  'Ravi Kumar',   'Call',        2.50,  4.00),
(2,  'Priya Sharma', 'Email',       5.00,  6.00),
(3,  'Ankit Verma',  'Chat',        1.00,  1.00),
(4,  'Sneha Patel',  'Back-Office', 3.00,  8.00),
(5,  'Ravi Kumar',   'Call',        6.50,  4.00),   -- VIOLATED
(6,  'Pooja Nair',   'Email',       4.50,  6.00),
(7,  'Ankit Verma',  'Call',        5.00,  4.00),   -- VIOLATED
(8,  'Mehul Joshi',  'Chat',        0.80,  1.00),
(9,  'Sneha Patel',  'Back-Office', 2.00,  8.00),
(10, 'Priya Sharma', 'Call',        4.00,  4.00),
(11, 'Pooja Nair',   'Chat',        1.80,  1.00),   -- VIOLATED
(12, 'Mehul Joshi',  'Email',       3.00,  6.00),
(13, 'Ravi Kumar',   'Back-Office', 9.00,  8.00),   -- VIOLATED
(14, 'Ankit Verma',  'Email',       7.00,  6.00),   -- VIOLATED
(15, 'Sneha Patel',  'Call',        3.50,  4.00);


-- STEP 3 : FIND LOW QUALITY SCORES  (Below 70)
-- ============================================================
SELECT
    audit_id,
    agent_name,
    audit_date,
    audit_type,
    quality_score,
    comments
FROM audit_records
WHERE quality_score < 70
ORDER BY quality_score ASC;

-- STEP 4 : FIND AVERAGE QUALITY SCORE  (Per Agent)
-- ============================================================

SELECT
    agent_name,
    COUNT(audit_id)             AS total_audits,
    ROUND(AVG(quality_score),2) AS avg_quality_score,
    ROUND(MIN(quality_score),2) AS min_score,
    ROUND(MAX(quality_score),2) AS max_score
FROM audit_records
GROUP BY agent_name
ORDER BY avg_quality_score DESC;

-- STEP 5 : COUNT AUDITS BY TYPE
-- ============================================================

SELECT
    audit_type,
    COUNT(audit_id)             AS total_audits,
    ROUND(AVG(quality_score),2) AS avg_score
FROM audit_records
GROUP BY audit_type
ORDER BY total_audits DESC;

-- STEP 6 : FIND ESCALATED CASES
-- ============================================================

SELECT
    audit_id,
    agent_name,
    audit_date,
    audit_type,
    quality_score,
    comments
FROM audit_records
WHERE is_escalated = TRUE
ORDER BY audit_date ASC;

-- STEP 7 : CHECK SLA VIOLATIONS
-- ============================================================

SELECT
    s.sla_id,
    s.audit_id,
    s.agent_name,
    s.case_type,
    s.resolution_time_hrs,
    s.sla_limit_hrs,
    ROUND(s.resolution_time_hrs - s.sla_limit_hrs, 2) AS exceeded_by_hrs,
    s.sla_status
FROM sla_records s
WHERE s.sla_status = 'Violated'
ORDER BY exceeded_by_hrs DESC;

-- STEP 8 : GENERATING MANAGEMENT REPORT
--          (Joins audit_records + sla_records)
-- ============================================================

SELECT
    a.audit_id,
    a.agent_name,
    a.audit_date,
    a.audit_type,
    a.quality_score,
    CASE
        WHEN a.quality_score >= 85 THEN 'Excellent'
        WHEN a.quality_score >= 70 THEN 'Satisfactory'
        ELSE                            'Needs Improvement'
    END                                     AS performance_band,
    a.is_escalated,
    s.resolution_time_hrs,
    s.sla_limit_hrs,
    s.sla_status
FROM audit_records a
JOIN sla_records s ON a.audit_id = s.audit_id
ORDER BY a.audit_date ASC;


-- Agent-Level KPI Summary (Subquery)
-- ============================================================

SELECT
    agent_name,
    total_audits,
    avg_quality_score,
    escalated_cases,
    sla_violations,
    CASE
        WHEN avg_quality_score >= 85 AND sla_violations = 0 THEN 'Top Performer'
        WHEN avg_quality_score >= 70 AND sla_violations <= 1 THEN 'Satisfactory'
        ELSE 'Needs Coaching'
    END AS agent_status
FROM (
    SELECT
        a.agent_name,
        COUNT(DISTINCT a.audit_id)                              AS total_audits,
        ROUND(AVG(a.quality_score), 2)                          AS avg_quality_score,
        SUM(CASE WHEN a.is_escalated = TRUE THEN 1 ELSE 0 END) AS escalated_cases,
        SUM(CASE WHEN s.sla_status = 'Violated' THEN 1 ELSE 0 END) AS sla_violations
    FROM audit_records a
    JOIN sla_records s ON a.audit_id = s.audit_id
    GROUP BY a.agent_name
) AS agent_summary
ORDER BY avg_quality_score DESC;
