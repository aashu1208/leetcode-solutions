# Write your MySQL query statement below
WITH CTE AS
(
    SELECT num,

    LAG(num) OVER(ORDER BY id) as previous,
    LEAD(num) OVER(ORDER BY id) as next

    FROM Logs
)

SELECT DISTINCT num as ConsecutiveNums
FROM CTE
WHERE num = previous
AND num = next