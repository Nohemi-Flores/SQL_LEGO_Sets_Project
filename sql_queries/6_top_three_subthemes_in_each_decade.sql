
WITH ranked_subthemes AS (
    SELECT
        CONCAT(FLOOR(year/10)*10, 's') AS decade,
        subtheme,
        COUNT(*) AS total_sets,
        ROW_NUMBER() OVER (
            PARTITION BY CONCAT(FLOOR(year/10)*10, 's')
            ORDER BY COUNT(*) DESC) AS rn
    FROM lego_sets
    WHERE subtheme IS NOT NULL
    GROUP BY 
        CONCAT(FLOOR(year/10)*10, 's'), 
        subtheme
)

SELECT
    decade,
    subtheme,
    total_sets
FROM ranked_subthemes
WHERE rn <= 3
ORDER BY 
    decade, 
    total_sets DESC;
