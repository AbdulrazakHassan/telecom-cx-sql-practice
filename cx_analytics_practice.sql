-- ============================================================================
-- SQL PRACTICE DATASET: TELECOM & CUSTOMER EXPERIENCE ANALYTICS
-- Topics Covered: SELECT, WHERE, GROUP BY, ORDER BY, HAVING, Aliasing, LIMIT
-- ============================================================================

-- 1. Create the table
DROP TABLE IF EXISTS customer_interactions;

CREATE TABLE customer_interactions (
    interaction_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    region VARCHAR(50),
    service_category VARCHAR(50),
    channel VARCHAR(30),
    plan_type VARCHAR(30),
    resolution_time_mins INT,
    csat_score INT, -- Customer Satisfaction Score (1 to 5)
    revenue_kes DECIMAL(10, 2),
    interaction_date DATE,
    is_resolved BOOLEAN
);

-- 2. Insert realistic sample records (35 rows)
INSERT INTO customer_interactions (
    interaction_id, customer_name, region, service_category, channel, plan_type,
    resolution_time_mins, csat_score, revenue_kes, interaction_date, is_resolved
) VALUES
(1001, 'Amina Hassan', 'Nairobi', 'Mobile Money', 'App', 'Prepaid', 5, 5, 150.00, '2026-11-01', TRUE),
(1002, 'Brian Kamau', 'Rift Valley', 'Home Fiber', 'Call Center', 'Postpaid', 45, 3, 4500.00, '2026-11-01', TRUE),
(1003, 'Catherine Ochieng', 'Nyanza', 'Mobile Data', 'Retail Shop', 'Prepaid', 12, 4, 500.00, '2026-11-02', TRUE),
(1004, 'David Mwangi', 'Central', 'SIM Replacement', 'Retail Shop', 'Prepaid', 20, 5, 100.00, '2026-11-02', TRUE),
(1005, 'Esther Wanjiku', 'Nairobi', 'Home Fiber', 'Call Center', 'Postpaid', 65, 2, 6200.00, '2026-11-03', FALSE),
(1006, 'Francis Mutua', 'Eastern', 'Mobile Money', 'USSD', 'Prepaid', 3, 5, 250.00, '2026-11-03', TRUE),
(1007, 'Grace Njoroge', 'Nairobi', 'Enterprise Solutions', 'Account Manager', 'Corporate', 120, 4, 25000.00, '2026-11-04', TRUE),
(1008, 'Henry Kiprop', 'Rift Valley', 'Mobile Data', 'App', 'Prepaid', 8, 4, 1000.00, '2026-11-04', TRUE),
(1009, 'Irene Atieno', 'Coast', 'Mobile Money', 'Retail Shop', 'Prepaid', 15, 5, 300.00, '2026-11-05', TRUE),
(1010, 'John Otieno', 'Nyanza', 'Home Fiber', 'Call Center', 'Postpaid', 55, 2, 3000.00, '2026-11-05', FALSE),
(1011, 'Khadija Omar', 'Coast', 'SIM Replacement', 'Retail Shop', 'Prepaid', 18, 4, 100.00, '2026-11-06', TRUE),
(1012, 'Lawrence Kariuki', 'Central', 'Mobile Data', 'USSD', 'Prepaid', 4, 5, 50.00, '2026-11-06', TRUE),
(1013, 'Mary Syombua', 'Eastern', 'Voice & SMS', 'Call Center', 'Prepaid', 25, 3, 200.00, '2026-11-07', TRUE),
(1014, 'Nathaniel Cheruiyot', 'Rift Valley', 'Enterprise Solutions', 'Account Manager', 'Corporate', 90, 5, 18500.00, '2026-11-07', TRUE),
(1015, 'Olivia Chebet', 'Nairobi', 'Mobile Data', 'App', 'Postpaid', 6, 5, 2000.00, '2026-11-08', TRUE),
(1016, 'Peter Maina', 'Central', 'Home Fiber', 'Call Center', 'Postpaid', 70, 1, 4500.00, '2026-11-08', FALSE),
(1017, 'Queenter Akinyi', 'Nyanza', 'Mobile Money', 'App', 'Prepaid', 4, 5, 450.00, '2026-11-09', TRUE),
(1018, 'Robert Makau', 'Eastern', 'SIM Replacement', 'Retail Shop', 'Prepaid', 22, 4, 100.00, '2026-11-09', TRUE),
(1019, 'Sarah Barasa', 'Western', 'Mobile Data', 'USSD', 'Prepaid', 5, 4, 350.00, '2026-11-10', TRUE),
(1020, 'Timothy Wafula', 'Western', 'Voice & SMS', 'Call Center', 'Prepaid', 30, 3, 150.00, '2026-11-10', TRUE),
(1021, 'Ursula Mwikali', 'Nairobi', 'Mobile Money', 'Retail Shop', 'Prepaid', 10, 5, 800.00, '2026-11-11', TRUE),
(1022, 'Victor Omondi', 'Nyanza', 'Voice & SMS', 'Call Center', 'Postpaid', 35, 2, 1200.00, '2026-11-11', FALSE),
(1023, 'Winnie Koech', 'Rift Valley', 'Home Fiber', 'Retail Shop', 'Postpaid', 40, 4, 3000.00, '2026-11-12', TRUE),
(1024, 'Xavier Ndegwa', 'Nairobi', 'Enterprise Solutions', 'Account Manager', 'Corporate', 110, 5, 32000.00, '2026-11-12', TRUE),
(1025, 'Yvonne Salim', 'Coast', 'Home Fiber', 'Call Center', 'Postpaid', 50, 3, 4500.00, '2026-11-13', TRUE),
(1026, 'Zachary Abdi', 'North Eastern', 'Mobile Money', 'USSD', 'Prepaid', 6, 4, 200.00, '2026-11-13', TRUE),
(1027, 'Abigail Chepkoech', 'Rift Valley', 'Mobile Money', 'App', 'Prepaid', 4, 5, 600.00, '2026-11-14', TRUE),
(1028, 'Benjamin Gitau', 'Central', 'Voice & SMS', 'Retail Shop', 'Prepaid', 14, 4, 250.00, '2026-11-14', TRUE),
(1029, 'Cynthia Nekesa', 'Western', 'Home Fiber', 'Call Center', 'Postpaid', 80, 1, 3000.00, '2026-11-15', FALSE),
(1030, 'Daniel Karanja', 'Nairobi', 'SIM Replacement', 'Retail Shop', 'Prepaid', 16, 5, 100.00, '2026-11-15', TRUE),
(1031, 'Eunice Mbithe', 'Eastern', 'Mobile Data', 'App', 'Prepaid', 7, 5, 750.00, '2026-11-16', TRUE),
(1032, 'Felix Owino', 'Nyanza', 'Enterprise Solutions', 'Account Manager', 'Corporate', 95, 4, 21000.00, '2026-11-16', TRUE),
(1033, 'Gloria Jeptoo', 'Rift Valley', 'SIM Replacement', 'Retail Shop', 'Prepaid', 19, 4, 100.00, '2026-11-17', TRUE),
(1034, 'Hassan Farah', 'North Eastern', 'Mobile Data', 'USSD', 'Prepaid', 5, 5, 300.00, '2026-11-17', TRUE),
(1035, 'Ivy Muthoni', 'Nairobi', 'Home Fiber', 'App', 'Postpaid', 25, 4, 6200.00, '2026-11-18', TRUE);

select * FROM customer_interactions;
