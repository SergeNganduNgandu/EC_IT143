-- Q: How many family members are in each department?

-- A: Let's query dbo.Family_Data grouped by Department to count the members in each department.

EXEC dbo.usp_simpsons_dept_count_load;
