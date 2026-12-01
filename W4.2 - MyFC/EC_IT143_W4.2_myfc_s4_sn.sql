DROP VIEW IF EXISTS dbo.v_myfc_team_players_load;
GO

CREATE VIEW dbo.v_myfc_team_players_load
AS
/*****************************************************************************************************************
NAME:    dbo.v_myfc_team_players_load
PURPOSE: Create the MyFC Team Player Count - Load view

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     12/01/2026   SNGANDU       1. Built this view for EC IT143 W4.2 Answer-Focused Approach (MyFC)


RUNTIME: 
1s

NOTES: 
Joins dbo.tblPlayerDim and dbo.tblTeamDim to count active players per team code (t_code).
 
******************************************************************************************************************/

SELECT t.t_code,
       COUNT(p.pl_id) AS player_count
FROM dbo.tblPlayerDim AS p
INNER JOIN dbo.tblTeamDim AS t
    ON p.t_id = t.t_id
GROUP BY t.t_code;
GO
