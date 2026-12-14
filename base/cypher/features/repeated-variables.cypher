// Repeated variable x in a pattern unifies both positions to the same node
OPTIONAL MATCH (x:Node)-[:SELF_PAIR]->(x)
WITH x, [[7, 7], [7, 9]] AS pairs
UNWIND pairs AS pair
RETURN pair,
       (pair[0] = pair[1]) AS same_pair,
       x IS NOT NULL AS matchedSelfLoop;
