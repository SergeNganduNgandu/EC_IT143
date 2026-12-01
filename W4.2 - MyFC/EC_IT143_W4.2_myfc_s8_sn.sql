-- Q: How many players are on each team?

-- A: Let's join dbo.tblPlayerDim and dbo.tblTeamDim to count the players per team code (t_code).

EXEC dbo.usp_myfc_team_players_load;
