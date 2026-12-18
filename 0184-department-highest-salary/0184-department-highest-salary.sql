# Write your MySQL query statement below
SELECT Department,
       Employee,
       Salary

FROM (SELECT 
      d.name as Department,
      e.name as Employee,
      e.salary as Salary,
      DENSE_RANK() OVER(PARTITION BY e.departmentId ORDER BY e.salary DESC) AS RNK
FROM Employee e
JOIN Department d
ON e.departmentId = d.id

      ) t

WHERE RNK = 1