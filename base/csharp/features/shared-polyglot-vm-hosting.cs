using System;
using Microsoft.VisualBasic;

// Directly instantiate a Visual Basic runtime collection on the shared .NET CLR heap.
var collection = new Collection();
collection.Add("alpha");
collection.Add("beta");

Console.WriteLine(collection.Count);
