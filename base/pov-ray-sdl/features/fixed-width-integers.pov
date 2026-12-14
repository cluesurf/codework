#version 3.7;
// POV-Ray stores numeric scalars as 64-bit IEEE-754 floats (8 bytes)
#declare Small = 127;
#declare Port = 65535;
#declare Counter = 1000000000000;
#debug concat("Int8(1B)=", str(Small, 0, 0), " UInt16(2B)=", str(Port, 0, 0), " Int64(8B)=", str(Counter, 0, 0), "\n")
