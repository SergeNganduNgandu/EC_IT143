-- Q: How many family members are in each department?

-- A: Let's query dbo.Family_Data grouped by Department to count the members in each department.

SELECT v.Department,
       v.member_count
INTO dbo.t_simpsons_dept_count
FROM dbo.v_simpsons_dept_count_load AS v;
