# Write your MySQL query statement below
SELECT DISTINCT num as ConsecutiveNums
FROM(


    SELECT num,

    LAG(num) OVER(ORDER BY id) as previous,
    LEAD(num) OVER(ORDER BY id) as next

    FROM Logs
) as t
WHERE num = previous
AND num = next