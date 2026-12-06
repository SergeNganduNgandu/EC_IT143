/*****************************************************************************************************************
NAME:    EC_IT143_W5.2_Simpsons_sn.sql
PURPOSE: Answer 4 analytical questions about the Simpsons community dataset using T-SQL.

MODIFICATION LOG:
Ver      Date        Author                  Description
-----   ----------   ---------------------   ---------------------------------------------------------------------
1.0     12/06/2026   Serge Ngandu Ngandu     1. Built this script for EC IT143 Assignment 5.2 (Simpsons Dataset)

RUNTIME: 
Xm Xs

NOTES: 
This script answers four stakeholder-driven questions on the Simpsons database (3 authored by Serge Ngandu Ngandu
and 1 authored by classmate Roland Kabongo Kayenga).
******************************************************************************************************************/

USE Simpsons;
GO

-- ===============================================================================================================
-- Q1 (Original Author: Serge Ngandu Ngandu | Stakeholder: Household Financial Manager Marge Simpson)
-- Question: Which household members have the highest total debit amounts on their credit card accounts across 
--           departments? I need to see each member's Name, Department, and total Debit from Family_Data and 
--           FBS_Viza_Costmo to manage household spending.
-- ===============================================================================================================
SELECT 
    f.Name, 
    f.Department, 
    SUM(ISNULL(v.Debit, 0)) AS Total_Debit
FROM dbo.Family_Data AS f
INNER JOIN dbo.FBS_Viza_Costmo AS v 
    ON LTRIM(RTRIM(f.Name)) = LTRIM(RTRIM(v.Member_Name))
GROUP BY 
    f.Name, 
    f.Department
ORDER BY 
    Total_Debit DESC;
GO


-- ===============================================================================================================
-- Q2 (Original Author: Serge Ngandu Ngandu | Stakeholder: Operations Director Montgomery Burns)
-- Question: What is the total transaction amount and transaction count per expense category for each active 
--           employee? Please combine Family_Data and Planet_Express to display Name, Job_Title, Category, and 
--           total Amount so we can review company-related charges.
-- ===============================================================================================================
SELECT 
    f.Name, 
    f.Job_Title, 
    p.Category, 
    COUNT(*) AS Txn_Count, 
    SUM(ISNULL(p.Amount, 0)) AS Total_Amount
FROM dbo.Family_Data AS f
INNER JOIN dbo.Planet_Express AS p 
    ON LTRIM(RTRIM(f.Name)) = LTRIM(RTRIM(p.Card_Member))
WHERE f.Status = 'Active'
GROUP BY 
    f.Name, 
    f.Job_Title, 
    p.Category
ORDER BY 
    Total_Amount DESC;
GO


-- ===============================================================================================================
-- Q3 (Original Author: Serge Ngandu Ngandu | Stakeholder: Accounting Auditor Waylon Smithers)
-- Question: How do total credit card debits compare against Planet Express charges for each household member? 
--           I need to join Family_Data, FBS_Viza_Costmo, and Planet_Express on member names to display Name, 
--           Department, total Debit, and total Amount for budget reconciliation.
-- ===============================================================================================================
SELECT 
    f.Name, 
    f.Department,
    SUM(ISNULL(v.Debit, 0)) AS Total_Viza_Debit,
    SUM(ISNULL(p.Amount, 0)) AS Total_PlanetExpress_Amount
FROM dbo.Family_Data AS f
LEFT JOIN dbo.FBS_Viza_Costmo AS v 
    ON LTRIM(RTRIM(f.Name)) = LTRIM(RTRIM(v.Member_Name))
LEFT JOIN dbo.Planet_Express AS p 
    ON LTRIM(RTRIM(f.Name)) = LTRIM(RTRIM(p.Card_Member))
GROUP BY 
    f.Name, 
    f.Department
ORDER BY 
    f.Name ASC;
GO


-- ===============================================================================================================
-- Q4 (Original Author: Roland Kabongo Kayenga | Classmate Question from 4.3 Discussion)
-- Question: Which category has the highest average value for the primary metric in your dataset, and how does 
--           it compare to the overall average? (Applied to Planet_Express spending categories and Amount)
-- ===============================================================================================================
SELECT 
    p.Category,
    COUNT(*) AS Transaction_Count,
    AVG(ISNULL(p.Amount, 0)) AS Category_Avg_Amount,
    (SELECT AVG(ISNULL(Amount, 0)) FROM dbo.Planet_Express) AS Overall_Avg_Amount,
    AVG(ISNULL(p.Amount, 0)) - (SELECT AVG(ISNULL(Amount, 0)) FROM dbo.Planet_Express) AS Variance_From_Overall_Avg
FROM dbo.Planet_Express AS p
GROUP BY 
    p.Category
ORDER BY 
    Category_Avg_Amount DESC;
GO