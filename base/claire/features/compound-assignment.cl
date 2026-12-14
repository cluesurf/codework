callCounter:integer := 0

[getIndex() : integer ->
  callCounter :+ 1,
  2]

[bumpSlot(counts:list<integer>) : integer ->
  counts[getIndex()] :+ 5,
  counts[2]]
