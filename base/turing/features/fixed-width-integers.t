var small : int1 := 127
var port : nat2 := 65535
var counter : int4 := 1000000000
var wide : real8 := 1000000000000.0

put "int1 bytes=", sizeof (small)
put "nat2 bytes=", sizeof (port)
put "int4 bytes=", sizeof (counter)
put "real8 bytes=", sizeof (wide)
