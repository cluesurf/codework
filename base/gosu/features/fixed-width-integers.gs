var small : byte = 127b
var port : char = 65535 as char
var counter : long = 1000000000000L

print("byte=${Byte.BYTES}B val=${small}")
print("uint16=${Character.BYTES}B val=${port as int}")
print("int64=${Long.BYTES}B val=${counter}")
