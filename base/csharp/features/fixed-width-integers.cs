using System;

sbyte small = 127;
ushort port = 65535;
long counter = 1_000_000_000_000L;

Console.WriteLine($"Int8: {small} ({sizeof(sbyte)} byte)");
Console.WriteLine($"UInt16: {port} ({sizeof(ushort)} bytes)");
Console.WriteLine($"Int64: {counter} ({sizeof(long)} bytes)");
