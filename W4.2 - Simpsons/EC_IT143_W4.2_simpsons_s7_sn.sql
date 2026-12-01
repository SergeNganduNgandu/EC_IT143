DROP PROCEDURE IF EXISTS dbo.usp_simpsons_dept_count_load;
GO

CREATE PROCEDURE dbo.usp_simpsons_dept_count_load
AS
/*****************************************************************************************************************
NAME:    dbo.usp_simpsons_dept_count_load
PURPOSE: Simpsons Department Member Count - Load user stored procedure

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     12/01/2026   SNGANDU       1. Built this procedure for EC IT143 W4.2 Answer-Focused Approach (Simpsons)


RUNTIME: 
1s

NOTES: 
Truncates and reloads dbo.t_simpsons_dept_count from dbo.v_simpsons_dept_count_load.
 
******************************************************************************************************************/

BEGIN

    -- 1) Reload data

    TRUNCATE TABLE dbo.t_simpsons_dept_count;

    INSERT INTO dbo.t_simpsons_dept_count
    SELECT v.Department,
           v.member_count
    FROM dbo.v_simpsons_dept_count_load AS v;

    -- 2) Review results

    SELECT t.*
    FROM dbo.t_simpsons_dept_count AS t;

END;
GO
