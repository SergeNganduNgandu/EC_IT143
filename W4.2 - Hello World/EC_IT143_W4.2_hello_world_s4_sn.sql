DROP VIEW IF EXISTS dbo.v_hello_world_load;
GO

CREATE VIEW dbo.v_hello_world_load
AS
/*****************************************************************************************************************
NAME:    dbo.v_hello_world_load
PURPOSE: Create the Hello World - Load view

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     12/01/2026   SNGANDU       1. Built this view for EC IT143 W4.2 Answer-Focused Approach


RUNTIME: 
1s

NOTES: 
This view serves as the transformation source for loading the Hello World table in EC_IT143_DA.
 
******************************************************************************************************************/

SELECT 'Hello World' AS my_message,
       GETDATE() AS current_date_time;
GO
