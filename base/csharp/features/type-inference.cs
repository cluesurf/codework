using System;
using System.Linq;

var items = new[] { 1, 2, 3 };
var doubled = items.Select(x => x * 2);
var total = doubled.Sum();
Console.WriteLine(total);
