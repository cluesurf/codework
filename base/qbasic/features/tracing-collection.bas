' Mark-and-sweep pass over fixed node pool: 1->2->3 reachable, 4<->5 orphan cycle
DIM nextNode(1 TO 5) AS INTEGER
DIM marked(1 TO 5) AS INTEGER
nextNode(1) = 2: nextNode(2) = 3: nextNode(3) = 0
nextNode(4) = 5: nextNode(5) = 4
DIM cur AS INTEGER
cur = 1
DO WHILE cur <> 0 AND marked(cur) = 0
  marked(cur) = 1
  cur = nextNode(cur)
LOOP
DIM i AS INTEGER
FOR i = 1 TO 5
  IF marked(i) = 0 THEN nextNode(i) = 0
NEXT i
PRINT "alive:"; marked(1); marked(2); marked(3); "freed:"; marked(4); marked(5)
