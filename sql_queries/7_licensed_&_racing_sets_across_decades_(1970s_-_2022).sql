
SELECT
    CONCAT(FLOOR(year/10)*10, 's') AS decade,
    subtheme,
    COUNT(*) AS total_sets
FROM
    lego_sets
WHERE
    subtheme IN ('Licensed', 'Racing')
GROUP BY
    FLOOR(year/10)*10,
    subtheme
ORDER BY
    decade;