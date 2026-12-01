DROP TABLE IF EXISTS dbo.t_myfc_team_players;
GO

CREATE TABLE dbo.t_myfc_team_players
(
    t_code       VARCHAR(5) NOT NULL,
    player_count INT        NOT NULL
                            DEFAULT 0,
    CONSTRAINT PK_t_myfc_team_players PRIMARY KEY CLUSTERED (t_code ASC)
);
GO
