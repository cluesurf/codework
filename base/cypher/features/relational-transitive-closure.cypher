MATCH (start:Node { id: "A" })-[:NEXT*1..]->(reached:Node)
WITH collect(DISTINCT reached.id) AS reachableFromA
OPTIONAL MATCH (cycleNode:Node)-[:NEXT*1..]->(cycleNode)
WITH reachableFromA, count(cycleNode) = 0 AS isAcyclic
RETURN reachableFromA, isAcyclic;
