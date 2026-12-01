CREATE PROCEDURE dbo.usp_hello_world_load
AS
/*****************************************************************************************************************
NAME:    dbo.usp_hello_world_load
PURPOSE: Hello World - Load user stored procedure

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     12/01/2026   SNGANDU       1. Built this procedure for EC IT143 W4.2 Answer-Focused Approach


RUNTIME: 
1s

NOTES: 
Truncates and reloads dbo.t_hello_world from dbo.v_hello_world_load.
 
******************************************************************************************************************/

BEGIN

    -- 1) Reload data

    TRUNCATE TABLE dbo.t_hello_world;

    INSERT INTO dbo.t_hello_world
    SELECT v.my_message,
           v.current_date_time
    FROM dbo.v_hello_world_load AS v;

    -- 2) Review results

    SELECT t.*
    FROM dbo.t_hello_world AS t;

END;
GO
