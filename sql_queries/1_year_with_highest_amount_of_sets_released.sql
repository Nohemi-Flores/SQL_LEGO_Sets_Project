
WITH sets_by_year AS
(
SELECT
    year,
    COUNT(*) AS set_count
FROM lego_sets
GROUP BY year
),

years_ranked_by_set_count AS
(
SELECT
    year,
    set_count,
    DENSE_RANK () OVER (ORDER BY set_count DESC) AS rn
FROM
    sets_by_year
)

SELECT 
    year,
    set_count
FROM   
    years_ranked_by_set_count
WHERE 
    rn = 1;