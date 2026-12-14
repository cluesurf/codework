using System;

byte small = 255;
var wide = 1000L;
var ratio = 0.5f;

Console.WriteLine($"{small} ({sizeof(byte)} byte)");
Console.WriteLine($"{wide} ({sizeof(long)} bytes, {wide.GetType().Name})");
Console.WriteLine($"{ratio} ({sizeof(float)} bytes, {ratio.GetType().Name})");
