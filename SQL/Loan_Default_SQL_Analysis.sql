CREATE DATABASE loan_risk_analysis;
USE loan_risk_analysis;
SHOW TABLES;
-- Total Records Check
SELECT COUNT(*)
FROM Loan_Default_Cleaned;

-- =====================================================
-- PROJECT: LOAN DEFAULT & CREDIT RISK ANALYSIS
-- TOOL: MYSQL
-- TABLE: Loan_Default_Cleaned
-- =====================================================

-- 1. DATABASE
CREATE DATABASE IF NOT EXISTS loan_risk_analysis;
USE loan_risk_analysis;

-- 2. TABLE INFORMATION
SHOW TABLES;

DESCRIBE Loan_Default_Cleaned;

-- 3. TOTAL RECORDS
SELECT COUNT(*) AS Total_Loans
FROM Loan_Default_Cleaned;

-- 4. SAMPLE DATA
SELECT *
FROM Loan_Default_Cleaned
LIMIT 10;

-- 5. DUPLICATE CHECK
SELECT COUNT(*) - COUNT(DISTINCT LoanID) AS Duplicate_Records
FROM Loan_Default_Cleaned;

-- 6. MISSING VALUES
SELECT
    SUM(Age IS NULL) AS Missing_Age,
    SUM(Income IS NULL) AS Missing_Income,
    SUM(LoanAmount IS NULL) AS Missing_LoanAmount,
    SUM(CreditScore IS NULL) AS Missing_CreditScore
FROM Loan_Default_Cleaned;

-- 7. TOTAL LOAN AMOUNT
SELECT SUM(LoanAmount) AS Total_Loan_Amount
FROM Loan_Default_Cleaned;

-- 8. AVERAGE LOAN AMOUNT
SELECT ROUND(AVG(LoanAmount),2) AS Average_Loan_Amount
FROM Loan_Default_Cleaned;

-- 9. DEFAULTED LOANS
SELECT COUNT(*) AS Defaulted_Loans
FROM Loan_Default_Cleaned
WHERE `Default` = 1;

-- 10. NON DEFAULTED LOANS
SELECT COUNT(*) AS Non_Defaulted_Loans
FROM Loan_Default_Cleaned
WHERE `Default` = 0;

-- 11. DEFAULT RATE
SELECT
    ROUND(SUM(`Default`) * 100.0 / COUNT(*),2)
    AS Default_Rate_Percentage
FROM Loan_Default_Cleaned;

-- 12. GOOD LOANS VS BAD LOANS
SELECT
    CASE
        WHEN `Default` = 0 THEN 'Good Loan'
        ELSE 'Bad Loan'
    END AS Loan_Status,
    COUNT(*) AS Total_Loans
FROM Loan_Default_Cleaned
GROUP BY `Default`;

-- 13. EMPLOYMENT TYPE ANALYSIS
SELECT
    EmploymentType,
    COUNT(*) AS Total_Loans,
    SUM(`Default`) AS Defaulted_Loans,
    ROUND(AVG(`Default`) * 100,2) AS Default_Rate
FROM Loan_Default_Cleaned
GROUP BY EmploymentType
ORDER BY Default_Rate DESC;

-- 14. EDUCATION ANALYSIS
SELECT
    Education,
    COUNT(*) AS Total_Loans,
    SUM(`Default`) AS Defaulted_Loans,
    ROUND(AVG(`Default`) * 100,2) AS Default_Rate
FROM Loan_Default_Cleaned
GROUP BY Education
ORDER BY Default_Rate DESC;

-- 15. LOAN PURPOSE ANALYSIS
SELECT
    LoanPurpose,
    COUNT(*) AS Total_Loans,
    SUM(`Default`) AS Defaulted_Loans,
    ROUND(AVG(`Default`) * 100,2) AS Default_Rate
FROM Loan_Default_Cleaned
GROUP BY LoanPurpose
ORDER BY Default_Rate DESC;

-- 16. AGE GROUP ANALYSIS
SELECT
    CASE
        WHEN Age < 25 THEN 'Below 25'
        WHEN Age BETWEEN 25 AND 35 THEN '25-35'
        WHEN Age BETWEEN 36 AND 50 THEN '36-50'
        ELSE 'Above 50'
    END AS Age_Group,
    COUNT(*) AS Total_Loans,
    SUM(`Default`) AS Defaulted_Loans,
    ROUND(AVG(`Default`) * 100,2) AS Default_Rate
FROM Loan_Default_Cleaned
GROUP BY Age_Group
ORDER BY Default_Rate DESC;

-- 17. INCOME ANALYSIS
SELECT
    `Default`,
    ROUND(AVG(Income),2) AS Average_Income
FROM Loan_Default_Cleaned
GROUP BY `Default`;

-- 18. CREDIT SCORE ANALYSIS
SELECT
    `Default`,
    ROUND(AVG(CreditScore),2) AS Average_Credit_Score
FROM Loan_Default_Cleaned
GROUP BY `Default`;

SELECT
    CASE
        WHEN CreditScore < 580 THEN 'Poor'
        WHEN CreditScore < 670 THEN 'Fair'
        WHEN CreditScore < 740 THEN 'Good'
        ELSE 'Very Good'
    END AS Credit_Category,
    COUNT(*) AS Total_Loans,
    SUM(`Default`) AS Defaulted_Loans,
    ROUND(AVG(`Default`) * 100, 2) AS Default_Rate
FROM Loan_Default_Cleaned
GROUP BY Credit_Category
ORDER BY Default_Rate DESC;

-- 20. HIGH VALUE LOANS
SELECT *
FROM Loan_Default_Cleaned
WHERE LoanAmount > (
    SELECT AVG(LoanAmount)
    FROM Loan_Default_Cleaned
);

-- 21. CTE ANALYSIS
WITH Loan_Summary AS (
    SELECT
        EmploymentType,
        COUNT(*) AS Total_Loans,
        SUM(`Default`) AS Defaulted_Loans
    FROM Loan_Default_Cleaned
    GROUP BY EmploymentType
)
SELECT
    EmploymentType,
    Total_Loans,
    Defaulted_Loans,
    ROUND(Defaulted_Loans * 100.0 / Total_Loans,2)
    AS Default_Rate
FROM Loan_Summary
ORDER BY Default_Rate DESC;

-- 22. WINDOW FUNCTION
SELECT
    LoanID,
    LoanAmount,
    CreditScore,
    RANK() OVER (ORDER BY LoanAmount DESC) AS Loan_Rank
FROM Loan_Default_Cleaned;

-- =====================================================
-- END OF PROJECT SQL SCRIPT
-- =====================================================
DESCRIBE Loan_Default_Cleaned;


-- CTE: Employment Type Analysis
WITH Loan_Summary AS (
    SELECT
        EmploymentType,
        COUNT(*) AS Total_Loans,
        SUM(`Default`) AS Defaulted_Loans
    FROM Loan_Default_Cleaned
    GROUP BY EmploymentType
)
SELECT
    EmploymentType,
    Total_Loans,
    Defaulted_Loans,
    ROUND(Defaulted_Loans * 100.0 / Total_Loans, 2) AS Default_Rate
FROM Loan_Summary
ORDER BY Default_Rate DESC;

-- Loan Amount Ranking (Window Function)
SELECT
    LoanID,
    LoanAmount,
    CreditScore,
    RANK() OVER (ORDER BY LoanAmount DESC) AS Loan_Rank
FROM Loan_Default_Cleaned;

-- Power BI Summary
SELECT
    EmploymentType,
    LoanPurpose,
    COUNT(*) AS Total_Loans,
    SUM(`Default`) AS Defaulted_Loans,
    ROUND(AVG(LoanAmount), 2) AS Average_Loan,
    ROUND(AVG(Income), 2) AS Average_Income,
    ROUND(AVG(CreditScore), 2) AS Average_Credit_Score,
    ROUND(AVG(`Default`) * 100, 2) AS Default_Rate
FROM Loan_Default_Cleaned
GROUP BY EmploymentType, LoanPurpose;