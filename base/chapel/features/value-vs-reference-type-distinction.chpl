record PointStruct {
  var x: int;
}

class PointClass {
  var x: int;
}

var originalStruct = new PointStruct(1);
var copyStruct = originalStruct;
copyStruct.x = 99;

var originalClass = new shared PointClass(1);
var copyClass = originalClass;
copyClass.x = 99;

assert(originalStruct.x == 1 && copyStruct.x == 99);
assert(originalClass.x == 99 && copyClass.x == 99);
writeln("struct=", (originalStruct.x, copyStruct.x), " class=", (originalClass.x, copyClass.x));
