-- Q: How many family members are in each department?

-- A: Let's query dbo.Family_Data grouped by Department to count the members in each department.

-- 1) Reload data

TRUNCATE TABLE dbo.t_simpsons_dept_count;

INSERT INTO dbo.t_simpsons_dept_count
SELECT v.Department,
       v.member_count
FROM dbo.v_simpsons_dept_count_load AS v;

-- 2) Review results

SELECT t.*
FROM dbo.t_simpsons_dept_count AS t;
