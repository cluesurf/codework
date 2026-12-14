using System;

ReadOnlySpan<byte> magic = "PNG\x0A"u8;

Console.WriteLine(magic.Length);
Console.WriteLine(string.Join(", ", magic.ToArray()));
