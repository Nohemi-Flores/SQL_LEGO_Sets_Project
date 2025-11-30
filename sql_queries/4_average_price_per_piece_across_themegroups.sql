
SELECT
    themegroup,
    ROUND(AVG(us_retailprice/pieces),2) AS avg_price_per_piece,
    ROUND(AVG(pieces),0) AS avg_piece_count_per_subtheme
FROM
    lego_sets
WHERE
    us_retailprice IS NOT NULL AND
    pieces > 0
GROUP BY
    themegroup
ORDER BY
   avg_price_per_piece DESC;
