using System;

// Roslyn assigns stable diagnostic codes to every compiler error.
// Assigning a string to int reports CS0029: Cannot implicitly convert type 'string' to 'int'.
// int count = "abc";
int count = 42;
Console.WriteLine($"verified count={count}");
