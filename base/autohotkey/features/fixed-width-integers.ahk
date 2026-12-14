#Requires AutoHotkey v2.0

smallBuf := Buffer(1)
NumPut("Char", 127, smallBuf)

portBuf := Buffer(2)
NumPut("UShort", 65535, portBuf)

counterBuf := Buffer(8)
NumPut("Int64", 1000000000000, counterBuf)

sizes := [smallBuf.Size, portBuf.Size, counterBuf.Size] ; [1, 2, 8]
values := [NumGet(smallBuf, "Char"), NumGet(portBuf, "UShort"), NumGet(counterBuf, "Int64")]
