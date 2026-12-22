-- bench-sim.lang binds input(payload, sizes, width) in a fresh memory database.
-- Blocks are independent. Within each block sources precede queries.
blocks AS (
  SELECT b.key AS bank, b.value ->> 0 AS docs, b.value ->> 1 AS queries
  FROM input, json_each(input.sizes) b
),
layout AS (
  SELECT *, sum(docs + queries) OVER (ORDER BY bank) - docs - queries AS base
  FROM blocks
),
vectors AS MATERIALIZED (
  SELECT v.key AS id, v.type AS kind, v.value AS coords
  FROM input, json_each(input.payload, '$.embeddings') v
),
axes AS MATERIALIZED (
  SELECT v.id, c.key AS dim, c.type AS kind, c.value * 1.0 AS val
  FROM vectors v, json_each(v.coords) c
  WHERE v.kind = 'array'
),
lengths AS MATERIALIZED (
  SELECT id, count(*) AS n, min(kind IN ('real','integer')) AS numeric,
         sqrt(sum(val * val ORDER BY dim)) AS length
  FROM axes GROUP BY id
),
admitted AS (
  SELECT json_extract(payload, '$.model') = 'nomic-embed-text:latest'
     AND json_type(payload, '$.embeddings') = 'array'
     AND (SELECT count(*) FROM vectors) = (SELECT sum(docs + queries) FROM layout)
     AND (SELECT count(*) FROM lengths
          WHERE n = input.width AND numeric AND length > 0 AND length < 1e100)
          = (SELECT count(*) FROM vectors)
     AND (SELECT min(docs > 0 AND queries > 0) FROM layout) AS ok
  FROM input
),
unit AS MATERIALIZED (
  SELECT bank, a.id - base AS pos, a.id >= base + docs AS query,
         a.dim, a.val / l.length AS val
  FROM layout JOIN axes a ON a.id >= base AND a.id < base + docs + queries
       JOIN lengths l ON l.id = a.id
),
scores AS (
  SELECT q.bank, q.pos AS query_id, d.pos AS source_id,
         CAST(round(1000000000.0 * sum(q.val * d.val ORDER BY q.dim)) AS INTEGER) AS score
  FROM unit q JOIN unit d ON q.bank = d.bank AND q.dim = d.dim
  WHERE q.query = 1 AND d.query = 0
  GROUP BY q.bank, q.pos, d.pos
),
rows AS (
  SELECT bank, query_id, json_group_array(score ORDER BY source_id) AS cells
  FROM scores GROUP BY bank, query_id
),
matrices AS (
  SELECT bank, json_group_array(json(cells) ORDER BY query_id) AS matrix
  FROM rows GROUP BY bank
)
SELECT CASE WHEN ok THEN (SELECT json_group_array(json(matrix) ORDER BY bank) FROM matrices)
            ELSE 'null' END
FROM admitted;
