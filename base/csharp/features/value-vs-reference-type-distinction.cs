using System;

var originalStruct = new PointStruct { X = 1 };
var copyStruct = originalStruct;
copyStruct.X = 99;

var originalClass = new PointClass { X = 1 };
var copyClass = originalClass;
copyClass.X = 99;

Console.WriteLine($"struct: {originalStruct.X}, {copyStruct.X}");
Console.WriteLine($"class: {originalClass.X}, {copyClass.X}");

struct PointStruct { public int X; }
class PointClass { public int X; }
