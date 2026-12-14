EnableExplicit

Define small.b = 127
Define port.u = 65535
Define counter.q = 1000000000000

Debug Str(small) + " bytes=" + Str(SizeOf(small))
Debug Str(port) + " bytes=" + Str(SizeOf(port))
Debug Str(counter) + " bytes=" + Str(SizeOf(counter))
