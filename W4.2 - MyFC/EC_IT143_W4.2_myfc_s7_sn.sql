DROP PROCEDURE IF EXISTS dbo.usp_myfc_team_players_load;
GO

CREATE PROCEDURE dbo.usp_myfc_team_players_load
AS
/*****************************************************************************************************************
NAME:    dbo.usp_myfc_team_players_load
PURPOSE: MyFC Team Player Count - Load user stored procedure

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     12/01/2026   SNGANDU       1. Built this procedure for EC IT143 W4.2 Answer-Focused Approach (MyFC)


RUNTIME: 
1s

NOTES: 
Truncates and reloads dbo.t_myfc_team_players from dbo.v_myfc_team_players_load.
 
******************************************************************************************************************/

BEGIN

    -- 1) Reload data

    TRUNCATE TABLE dbo.t_myfc_team_players;

    INSERT INTO dbo.t_myfc_team_players
    SELECT v.t_code,
           v.player_count
    FROM dbo.v_myfc_team_players_load AS v;

    -- 2) Review results

    SELECT t.*
    FROM dbo.t_myfc_team_players AS t;

END;
GO
