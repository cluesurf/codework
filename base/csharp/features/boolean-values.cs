using System;

bool isReady = true;
bool hasError = false;

Console.WriteLine(isReady && !hasError);
Console.WriteLine(!isReady || hasError);
Console.WriteLine(isReady.GetType() == typeof(bool));
// if (1) { } // Compile error CS0029: Cannot implicitly convert type 'int' to 'bool'
