/*****************************************************************************************************************
NAME:    EC_IT143_W5.2_MyFC_sn.sql
PURPOSE: Answer 4 analytical questions about the MyFC community dataset using T-SQL.

MODIFICATION LOG:
Ver      Date        Author                  Description
-----   ----------   ---------------------   ---------------------------------------------------------------------
1.0     12/06/2026   Serge Ngandu Ngandu     1. Built this script for EC IT143 Assignment 5.2 (MyFC Dataset)

RUNTIME: 
Xm Xs

NOTES: 
This script answers four stakeholder-driven questions on the MyFC database (3 authored by Serge Ngandu Ngandu
and 1 authored by classmate Brunno Santiago Sander Taroco).
******************************************************************************************************************/

USE MyFC;
GO

-- ===============================================================================================================
-- Q1 (Original Author: Serge Ngandu Ngandu | Stakeholder: Head Coach Carlo Ancelotti)
-- Question: What is the total month-to-date salary and player count for each field position across the club? 
--           I need to join tblPlayerDim, tblPositionDim, and tblPlayerFact to view p_name, player count, and 
--           total mtd_salary for roster budgeting.
-- ===============================================================================================================
SELECT 
    pos.p_name AS Position_Name, 
    COUNT(DISTINCT p.pl_id) AS Player_Count, 
    SUM(f.mtd_salary) AS Total_MTD_Salary
FROM dbo.tblPlayerDim AS p
INNER JOIN dbo.tblPositionDim AS pos 
    ON p.p_id = pos.p_id
INNER JOIN dbo.tblPlayerFact AS f 
    ON p.pl_id = f.pl_id
GROUP BY 
    pos.p_name
ORDER BY 
    Total_MTD_Salary DESC;
GO


-- ===============================================================================================================
-- Q2 (Original Author: Serge Ngandu Ngandu | Stakeholder: Technical Director Paolo Maldini)
-- Question: How does our current active player count per position compare to the target roster size? Please 
--           join tblPlayerDim and tblPositionDim to show p_code, p_name, actual player count, and p_target 
--           so we can identify recruitment priorities.
-- ===============================================================================================================
SELECT 
    pos.p_code AS Position_Code, 
    pos.p_name AS Position_Name, 
    COUNT(p.pl_id) AS Actual_Players, 
    pos.p_target AS Target_Players,
    (COUNT(p.pl_id) - pos.p_target) AS Variance_From_Target
FROM dbo.tblPositionDim AS pos
LEFT JOIN dbo.tblPlayerDim AS p 
    ON pos.p_id = p.p_id
GROUP BY 
    pos.p_code, 
    pos.p_name, 
    pos.p_target
ORDER BY 
    Variance_From_Target ASC;
GO


-- ===============================================================================================================
-- Q3 (Original Author: Serge Ngandu Ngandu | Stakeholder: Sports Performance Analyst Pep Guardiola)
-- Question: Who are the top-paid players within each team and field position based on recorded monthly salaries? 
--           Please combine tblPlayerDim, tblTeamDim, tblPositionDim, and tblPlayerFact to list pl_name, 
--           t_code, p_name, and maximum mtd_salary for contract benchmarking.
-- ===============================================================================================================
SELECT 
    t.t_code AS Team_Code, 
    pos.p_name AS Position_Name, 
    p.pl_name AS Player_Name, 
    MAX(f.mtd_salary) AS Max_MTD_Salary
FROM dbo.tblPlayerDim AS p
INNER JOIN dbo.tblTeamDim AS t 
    ON p.t_id = t.t_id
INNER JOIN dbo.tblPositionDim AS pos 
    ON p.p_id = pos.p_id
INNER JOIN dbo.tblPlayerFact AS f 
    ON p.pl_id = f.pl_id
GROUP BY 
    t.t_code, 
    pos.p_name, 
    p.pl_name
ORDER BY 
    t.t_code ASC, 
    Max_MTD_Salary DESC;
GO


-- ===============================================================================================================
-- Q4 (Original Author: Brunno Santiago Sander Taroco | Classmate Question from 4.3 Discussion)
-- Question: According to your MyFC Database: The club's financial manager wants to know how much money is 
--           allocated each month to the players' salaries for each team.
-- ===============================================================================================================
SELECT 
    t.t_code AS Team_Code,
    f.as_of_date AS Salary_Month,
    COUNT(DISTINCT p.pl_id) AS Player_Count,
    SUM(f.mtd_salary) AS Monthly_Salary_Allocation
FROM dbo.tblTeamDim AS t
INNER JOIN dbo.tblPlayerDim AS p 
    ON t.t_id = p.t_id
INNER JOIN dbo.tblPlayerFact AS f 
    ON p.pl_id = f.pl_id
GROUP BY 
    t.t_code,
    f.as_of_date
ORDER BY 
    t.t_code ASC,
    f.as_of_date ASC;
GO