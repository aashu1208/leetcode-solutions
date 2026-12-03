# Write your MySQL query statement below
SELECT DISTINCT num as ConsecutiveNums
FROM (

    SELECT num,
Lead(num, 1) OVER (ORDER BY id )as previous,
Lead(num, 2) OVER (ORDER BY id) as next
FROM Logs
) as t
WHERE num = previous 
AND num = next 



