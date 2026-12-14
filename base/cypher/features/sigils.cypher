// Cypher uses the $ sigil for query parameters
WITH coalesce($count, 2) AS count,
     coalesce($scores, [10, 20]) AS scores,
     coalesce($meta, { active: 1 }) AS meta
RETURN count + size(scores) AS total, meta.active AS active;
