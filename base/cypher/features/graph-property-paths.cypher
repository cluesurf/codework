// Transitive variable-length path -[:MANAGES*1..]-> follows edges to any depth
MATCH (ada:Person { name: "Ada" })-[:MANAGES*1..]->(report:Person)
RETURN DISTINCT report.name AS reachable
ORDER BY reachable ASC;
