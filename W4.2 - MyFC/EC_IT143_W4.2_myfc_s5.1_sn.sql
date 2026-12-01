-- Q: How many players are on each team?

-- A: Let's join dbo.tblPlayerDim and dbo.tblTeamDim to count the players per team code (t_code).

SELECT v.t_code,
       v.player_count
INTO dbo.t_myfc_team_players
FROM dbo.v_myfc_team_players_load AS v;
