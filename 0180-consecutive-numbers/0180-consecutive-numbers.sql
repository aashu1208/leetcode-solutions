# Write your MySQL query statement below
WITH CTE AS (



    SELECT num,

           LAG(num, 1) OVER(ORDER BY id) as prev,
           LEAD(num, 1) OVER(ORDER BY id) as next
    FROM Logs
)

SELECT DISTINCT num as ConsecutiveNums
FROM CTE
WHERE num = prev
and
num = next