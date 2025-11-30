
WITH minifigs_by_theme AS (
    SELECT
        theme,
        SUM(minifigs) AS total_minifigs,
        COUNT(*) AS total_sets
    FROM lego_sets
    WHERE minifigs IS NOT NULL
    GROUP BY theme
),

theme_with_most_minifigs AS (
SELECT
    theme,
    total_minifigs,
    total_sets,
    DENSE_RANK() OVER (ORDER BY total_minifigs DESC) AS rn
FROM minifigs_by_theme
),

set_with_most_minifigs_inside_most_theme AS (
SELECT
    t.set_id,
    t.name,
    t.year,
    t.minifigs,
    t.theme,
    t.US_retailprice
FROM
    lego_sets t
JOIN
    (SELECT
        theme
     FROM
        theme_with_most_minifigs
     WHERE rn = 1) s ON
    t.theme = s.theme
WHERE 
    t.minifigs IS NOT NULL
ORDER BY t.minifigs DESC
LIMIT 1
)

SELECT
    t.theme,
    t.total_minifigs,
    t.total_sets,
    s.set_id,
    s.name AS set_name,
    s.minifigs AS set_minifigs,
    s.US_retailprice,
   s. year
FROM theme_with_most_minifigs t
JOIN set_with_most_minifigs_inside_most_theme s ON t.theme = s.theme
WHERE t.rn = 1;
