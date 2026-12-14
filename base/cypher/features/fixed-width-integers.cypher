// Cypher INTEGER values use signed 64-bit representation (8 bytes)
WITH 127 AS small,
     65535 AS port,
     1000000000000 AS counter
RETURN
  small, (small >= -128 AND small <= 127) AS fitsInt8,
  port, (port >= 0 AND port <= 65535) AS fitsUInt16,
  counter, (counter IS :: INTEGER) AS isInt64;
