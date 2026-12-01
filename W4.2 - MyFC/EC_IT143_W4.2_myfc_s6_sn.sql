-- Q: How many players are on each team?

-- A: Let's join dbo.tblPlayerDim and dbo.tblTeamDim to count the players per team code (t_code).

-- 1) Reload data

TRUNCATE TABLE dbo.t_myfc_team_players;

INSERT INTO dbo.t_myfc_team_players
SELECT v.t_code,
       v.player_count
FROM dbo.v_myfc_team_players_load AS v;

-- 2) Review results

SELECT t.*
FROM dbo.t_myfc_team_players AS t;
