// Roslyn reports exact file:line:column spans with machine-applicable CodeFixes:
// const int count = 1; count = 2; -> CS0131 (cannot assign to constant)
// Console.WriteLine(totalCout);   -> CS0103 (Fix: Rename to 'totalCount')
using System;

int totalCount = 1;
totalCount += 1;
Console.WriteLine(totalCount);
