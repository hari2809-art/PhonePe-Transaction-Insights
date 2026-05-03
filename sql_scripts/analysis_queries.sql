USE phonepe;

-- =====================================
-- Case Study 1: Transaction Dynamics
-- =====================================
SELECT 
    state,
    year,
    type,
    SUM(amount) AS total_amount,
    SUM(count) AS total_count
FROM aggregated_transaction
GROUP BY state, year, type
ORDER BY total_amount DESC;

-- =====================================
-- Case Study 2: Device Dominance
-- =====================================
SELECT 
    brand,
    SUM(registeredUsers) AS total_users,
    SUM(appOpens) AS total_app_opens
FROM user_data
GROUP BY brand
ORDER BY total_users DESC;

-- =====================================
-- Case Study 3: Insurance Analysis
-- =====================================
SELECT 
    state,
    year,
    SUM(amount) AS total_amount,
    SUM(count) AS total_policies
FROM insurance_data
GROUP BY state, year
ORDER BY total_amount DESC;

-- =====================================
-- Case Study 4: Market Expansion
-- =====================================
SELECT 
    state,
    SUM(amount) AS total_amount
FROM aggregated_transaction
GROUP BY state
ORDER BY total_amount DESC
LIMIT 10;

-- =====================================
-- Case Study 5: User Growth
-- =====================================
SELECT 
    state,
    year,
    SUM(registeredUsers) AS total_users
FROM user_data
GROUP BY state, year
ORDER BY year, total_users DESC;