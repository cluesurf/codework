using System;

int counter = 5;
int before = counter++;
int after = ++counter;

Console.WriteLine($"before={before}, after={after}, counter={counter}");
