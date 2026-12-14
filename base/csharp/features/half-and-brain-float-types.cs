using System;
using System.Runtime.CompilerServices;

Half first = (Half)1.5f;
Half second = (Half)2.25f;
Half sum = first + second;
Half quantized = (Half)1000.5f;

Console.WriteLine($"size={Unsafe.SizeOf<Half>()} bytes");
Console.WriteLine($"{first} + {second} = {sum}");
Console.WriteLine($"quantized(1000.5)={quantized}");
