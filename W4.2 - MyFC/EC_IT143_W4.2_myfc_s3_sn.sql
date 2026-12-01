-- Q: How many players are on each team?

-- A: Let's join dbo.tblPlayerDim and dbo.tblTeamDim to count the players per team code (t_code).

SELECT t.t_code,
       COUNT(p.pl_id) AS player_count
FROM dbo.tblPlayerDim AS p
INNER JOIN dbo.tblTeamDim AS t
    ON p.t_id = t.t_id
GROUP BY t.t_code;
