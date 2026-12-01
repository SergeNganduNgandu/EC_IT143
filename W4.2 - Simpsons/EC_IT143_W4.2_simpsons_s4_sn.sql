DROP VIEW IF EXISTS dbo.v_simpsons_dept_count_load;
GO

CREATE VIEW dbo.v_simpsons_dept_count_load
AS
/*****************************************************************************************************************
NAME:    dbo.v_simpsons_dept_count_load
PURPOSE: Create the Simpsons Department Member Count - Load view

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     12/01/2026   SNGANDU       1. Built this view for EC IT143 W4.2 Answer-Focused Approach (Simpsons)


RUNTIME: 
1s

NOTES: 
Aggregates the count of members per department from dbo.Family_Data to feed dbo.t_simpsons_dept_count.
 
******************************************************************************************************************/

SELECT ISNULL(f.Department, 'Unknown') AS Department,
       COUNT(f.Member_ID) AS member_count
FROM dbo.Family_Data AS f
GROUP BY ISNULL(f.Department, 'Unknown');
GO
