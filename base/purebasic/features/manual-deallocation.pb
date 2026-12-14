EnableExplicit

Define *buf = AllocateMemory(4 * SizeOf(Integer))
PokeI(*buf + 0 * SizeOf(Integer), 5)
PokeI(*buf + 1 * SizeOf(Integer), 10)
PokeI(*buf + 2 * SizeOf(Integer), 15)
PokeI(*buf + 3 * SizeOf(Integer), 20)

Define i.i, total.i = 0
For i = 0 To 3
  total + PeekI(*buf + i * SizeOf(Integer))
Next i

FreeMemory(*buf)
*buf = #Null
Debug total
