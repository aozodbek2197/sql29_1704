-- 1-mashq
SELECT 
    N,
    CASE 
        WHEN P IS NULL THEN 'Root'
        WHEN N NOT IN (SELECT DISTINCT P FROM bst WHERE P IS NOT NULL) THEN 'Leaf'
        ELSE 'Inner'
    END AS Type
FROM bst
ORDER BY N;
-- 2-mashq
WITH RECURSIVE triangle AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM triangle WHERE n < 20
)
SELECT REPEAT('* ', 21 - n) AS pattern
FROM triangle
ORDER BY n;
