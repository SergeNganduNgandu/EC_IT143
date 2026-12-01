DROP TABLE IF EXISTS dbo.t_simpsons_dept_count;
GO

CREATE TABLE dbo.t_simpsons_dept_count
(
    Department   NVARCHAR(50) NOT NULL,
    member_count INT          NOT NULL
                              DEFAULT 0,
    CONSTRAINT PK_t_simpsons_dept_count PRIMARY KEY CLUSTERED (Department ASC)
);
GO
