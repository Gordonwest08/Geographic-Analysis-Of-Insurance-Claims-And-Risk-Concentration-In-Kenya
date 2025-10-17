-- GEOGRAPHIC ANALYSIS OF INSURANCE CLAIMS AND RISK CONCENTRATION IN KENYA

-- 1 Data Wrangling/Preparation

USE insurance_db;

#1a) Find NULLs in key columns

-- -- Check policyholders for missing region or birth date or 

SELECT
	*
FROM policyholders
WHERE Date_of_birth IS NULL OR Region IS NULL;


#b)

-- Check policies for missing start/end

SELECT
	*
FROM Policies
WHERE Start_date IS NULL OR End_date IS NULL;


#c
-- Check claims for missing claim_date or amount

SELECT
	*
FROM claims
WHERE Claim_date IS NULL OR Claim_amount IS NULL;


# 2 Dates validation

-- 2a) Finding invalid date ranges in policies

SELECT
	*
FROM Policies
WHERE Start_date>end_date;  
                                  -- A policy cannot end before it starts — this breaks all time-series logic

# 3 Finding and remoing duplicate IDs

-- check duplicate policyholder IDs
SELECT policyholder_id, COUNT(*)
FROM policyholders
GROUP BY policyholder_id
HAVING COUNT(*) > 1;         -- Primary keys must be unique 


#4 Standardize Text
-- 4a) Checking inconsistent regions

SELECT DISTINCT region
FROM insurance_db.policyholders
ORDER BY region;   -- Power BI maps will break if you have Nairobi vs nairobi vs Nairobii


# 5 Validating Relationships

-- 5 a) Locating orphaned records

-- Claims without valid policy
SELECT
	*
FROM Claims AS C
LEFT JOIN policies AS P
ON C.policy_id=P.policy_id
WHERE P.policy_id IS NULL;  -- A claim must originate from a particular policy


-- Policies without policyholders

SELECT
	*
FROM Policies AS P
LEFT JOIN Policyholders Ph
ON p.policyholder_id=Ph.policyholder_id
WHERE Ph.policyholder_id IS NULL; -- policy must belong to a valid customer


#6️ Flaging Outliers

-- Checking Claims that exceed the policy coverage amount.
WITH Fradulent_claims AS(
SELECT
	C.claim_id,
	C.claim_amount,
	P.coverage_amount,
    CASE
		WHEN C.claim_amount> P.coverage_amount
		THEN 'Fraud OR anomaly'
		ELSE 'Ok'
        END AS Status   
FROM Claims AS C
LEFT JOIN Policies AS P
ON C.policy_id=P.policy_id
)
SELECT
	*
FROM Fradulent_claims
WHERE status LIKE '%Fraud OR anomaly%';  -- Huge anomalies might be fraud, or wrong data entry





-- 2 Eploratory Data analysis

-- Total claim_amount 
SELECT

    SUM(Claim_amount) AS Total_claims
FROM Claims;


-- Total amount of claims per claim_status

SELECT
	claim_status,
	SUM(Claim_amount)  AS Claim_total_per_status
FROM Claims
GROUP BY Claim_status
ORDER BY SUM(Claim_amount) DESC ;

-- Total premium_amount
SELECT
	SUM(Premium_amount) AS Total_premiums
FROM Policies;


-- Average claim_amount

SELECT
	AVG(Claim_amount) AS Avg_claim_amount
FROM Claims;

-- Aerage premium_amount

SELECT
	AVG(Premium_amount) AS Avg_premiums
FROM policies ;


-- Total Premium per region & per policy_type and their rank within that region
WITH Premiums_per_region_per_policytype AS(
SELECT
	Ph.region,
    p.policy_type,
    SUM(Premium_amount) AS Total_premiums
FROM policyholders AS Ph
INNER JOIN Policies AS P
ON Ph.policyholder_id=P.policyholder_id
GROUP BY Ph.region,p.policy_type

)
SELECT
	*,
	ROW_NUMBER() OVER(PARTITION BY Region ORDER BY Total_premiums DESC) AS _Rank
FROM Premiums_per_region_per_policytype;


-- Claims distribution per month

SELECT	
	MONTHNAME(Claim_date) AS month_name,
	COUNT(*) AS Number_of_claims
FROM claims
GROUP BY MONTHNAME(Claim_date)
ORDER BY Number_of_claims DESC;


-- Total claims per policy type

SELECT
	P.Policy_type,
    SUM(C.Claim_amount) AS Total_claims
FROM Policies AS P
INNER JOIN Claims AS C
ON P.policy_id=C.policy_id
GROUP BY P.policy_type
ORDER BY SUM(C.Claim_amount)DESC;


-- number of claim reasons per  policy type
SELECT	
	C.Claim_reason,
    P.policy_type,
    COUNT(*) AS Total_claim_reason
FROM claims AS C
INNER JOIN Policies AS P
ON C.policy_id=P.policy_id
GROUP BY claim_reason,policy_type
ORDER BY COUNT(Claim_reason) DESC;


-- number of risks per region

WITH Regional_claim_reason_rank AS (SELECT
	Ph.region,
    c.claim_reason,
    COUNT(claim_reason) AS Total_claim_reason
FROM policyholders AS Ph
INNER JOIN Policies AS P
ON Ph.policyholder_id=p.policyholder_id
INNER JOIN claims AS C
ON P.policy_id=C.policy_id
GROUP BY Ph.region,c.claim_reason
)
SELECT
	*,
	RANK() OVER(PARTITION BY region ORDER BY Total_claim_reason DESC
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS _Rank
FROM Regional_claim_reason_rank;


-- distribution of risks per month

SELECT
	MONTHNAME(Claim_date) AS month_name,
    Claim_reason,
    COUNT(Claim_reason) AS Total_risks
FROM claims
GROUP BY month_name,claim_reason
ORDER BY COUNT(Claim_reason)DESC;


-- OBJECTIES
 
-- Query1 Objective1: Identify towns/regions with the highest number and amount of claims (Research Question 1)
-- Explanation: Joins claims, policies, and policyholders tables to aggregate claim counts and total claim amounts by region.
-- Results are ordered by total claim amount in descending order to highlight high-risk regions.
USE insurance_db;
SELECT 
    ph.region,
    COUNT(c.claim_id) AS claim_count,
    SUM(c.claim_amount) AS total_claim_amount
FROM claims c
JOIN policies p ON c.policy_id = p.policy_id
JOIN policyholders ph ON p.policyholder_id = ph.policyholder_id
WHERE c.claim_status = 'Approved'  -- Filter for approved claims to focus on valid claims
GROUP BY ph.region
ORDER BY total_claim_amount DESC
LIMIT 10;




    
-- Query2 Objective2: Seasonal and monthly trends in claims
-- Objective: Analyze seasonal trends in claims (Research Question 2)
-- Explanation: Adds a derived season column based on claim_date (March-May, October-November as Rainy; else Dry).
-- Aggregates claim counts and average claim amounts by season and month for temporal analysis.
USE insurance_db;
ALTER TABLE claims ADD COLUMN claim_month INT;
UPDATE claims SET claim_month = MONTH(claim_date);
ALTER TABLE claims ADD COLUMN season VARCHAR(20);
UPDATE claims SET season = CASE
    WHEN claim_month IN (3, 4, 5, 10, 11) THEN 'Rainy'
    ELSE 'Dry'
END;
SELECT 
    season,
    claim_month,
    COUNT(claim_id) AS claim_count,
    AVG(claim_amount) AS avg_claim_amount
FROM claims 
WHERE claim_status = 'Approved'
GROUP BY season, claim_month
ORDER BY claim_month;


-- Query 3: Claim reasons by geography
-- Objective: Compare claim reasons across different regions (Research Question 3)
-- Explanation: Joins claims, policies, and policyholders to group claims by region and claim reason.
-- Counts claims to show variation in reasons across geographies.
SELECT 
    ph.region,
    c.claim_reason,
    COUNT(c.claim_id) AS claim_count
FROM claims c
JOIN policies p ON c.policy_id = p.policy_id
JOIN policyholders ph ON p.policyholder_id = ph.policyholder_id
WHERE c.claim_status = 'Approved'
GROUP BY ph.region, c.claim_reason
ORDER BY ph.region, claim_count DESC;



-- Query 4: Average claim size by region and policy type
-- Objective: Evaluate average claim severity by region and policy type (Research Question 4)
-- Explanation: Joins claims, policies, and policyholders to calculate average claim amounts.
-- Groups by region and policy type to assess severity differences.
SELECT 
    ph.region,
    p.policy_type,
    AVG(c.claim_amount) AS avg_claim_amount
FROM claims c
JOIN policies p ON c.policy_id = p.policy_id
JOIN policyholders ph ON p.policyholder_id = ph.policyholder_id
WHERE c.claim_status = 'Approved'
GROUP BY ph.region, p.policy_type
ORDER BY avg_claim_amount DESC;



-- Query 5: Claims in high-density areas (Nairobi, Mombasa)
-- Objective: Evaluate if high claims are concentrated in high-density areas (Research Question 5)
-- Explanation: Filters for Nairobi and Mombasa, aggregating claim counts and total amounts.

-- Helps determine if urban areas have disproportionate claim activity.
USE insurance_db;
SELECT 
    ph.region,
    COUNT(c.claim_id) AS claim_count,
    SUM(c.claim_amount) AS total_claim_amount
FROM claims c
JOIN policies p ON c.policy_id = p.policy_id
JOIN policyholders ph ON p.policyholder_id = ph.policyholder_id
WHERE c.claim_status = 'Approved' AND ph.region IN ('Nairobi', 'Mombasa')
GROUP BY ph.region
ORDER BY total_claim_amount DESC;










