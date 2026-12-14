@minValue(-128)
@maxValue(127)
type Int8 = int

@minValue(0)
@maxValue(65535)
type UInt16 = int

type Int64 = int

var small Int8 = 127
var port UInt16 = 65535
var counter Int64 = 1000000000000

output values object = { small: small, port: port, counter: counter }
output byteSizes object = { small: 1, port: 2, counter: 8 }
