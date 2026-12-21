WITH
coords AS MATERIALIZED (
  SELECT v.key AS row_id, c.key AS dim, c.value AS val
  FROM json_each(CAST(readfile('nomic-vectors.json') AS TEXT), '$.embeddings') v,
       json_each(v.value) c
  WHERE c.type IN ('real', 'integer')
),
norms AS (
  SELECT row_id, count(*) AS width, sum(val * val) AS squared_norm
  FROM coords GROUP BY row_id
),
shape AS (
  SELECT count(*) AS vectors, min(width) AS narrow, max(width) AS wide,
         max(abs(squared_norm - 1)) AS max_error
  FROM norms
),
direction AS (
  SELECT dim, sum(CASE row_id % 2 WHEN 0 THEN val ELSE -val END) AS weight
  FROM coords WHERE row_id < 4 GROUP BY dim
),
differences AS (
  SELECT 1 + (row_id - 4) / 2 AS id, dim,
         sum(CASE row_id % 2 WHEN 0 THEN val ELSE -val END) AS delta
  FROM coords WHERE row_id >= 4 GROUP BY id, dim
),
margins AS (
  SELECT id, sum(delta * weight) AS margin
  FROM differences JOIN direction USING (dim) GROUP BY id
),
predictions AS (
  SELECT id, margin, CASE WHEN margin > 0 THEN 'F' WHEN margin < 0 THEN 'S' ELSE 'X' END AS guess
  FROM margins
),
labels AS (
  SELECT key + 1 AS id, json_extract(value, '$.gold') AS gold
  FROM json_each('[' || replace(trim(CAST(readfile('second-set.jsonl') AS TEXT), char(10)), char(10), ',') || ']')
)
SELECT id, gold, guess, printf('%+.8f', margin) AS margin,
       sum(guess = gold) OVER () AS correct, count(*) OVER () AS affirmed,
       vectors, narrow, wide, printf('%.3g',max_error) AS norm_error
FROM predictions JOIN labels USING (id) CROSS JOIN shape
WHERE gold IN ('F','S')
ORDER BY id;
