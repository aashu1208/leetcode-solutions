# Write your MySQL query statement below
SELECT Department,
       Employee,
       Salary
FROM (select d.name as Department,
              e.name as Employee,
              e.salary as Salary,

DENSE_RANK() OVER(PARTITION BY e.departmentId ORDER BY e.salary DESC)
as rnk

from Employee e
JOIN Department d
ON e.departmentId = d.id



) as t

WHERE rnk = 1