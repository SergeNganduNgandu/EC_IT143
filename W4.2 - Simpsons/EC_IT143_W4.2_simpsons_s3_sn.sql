-- Q: How many family members are in each department?

-- A: Let's query dbo.Family_Data grouped by Department to count the members in each department.

SELECT f.Department,
       COUNT(f.Member_ID) AS member_count
FROM dbo.Family_Data AS f
GROUP BY f.Department;
