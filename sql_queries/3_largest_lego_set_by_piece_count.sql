
WITH sets_ranked_by_piece_count AS (
SELECT
    year,
    set_id,
    name,
    pieces,
    DENSE_RANK() OVER (ORDER BY pieces DESC) AS rn
FROM
    lego_sets
WHERE 
    pieces IS NOT NULL
)

SELECT
    year,
    set_id,
    name,
    pieces
FROM
    sets_ranked_by_piece_count
WHERE 
    rn = 1;