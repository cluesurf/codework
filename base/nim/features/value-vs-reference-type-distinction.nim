type
  PointStruct = object
    x: int
  PointClass = ref object
    x: int

var originalStruct = PointStruct(x: 1)
var copyStruct = originalStruct
copyStruct.x = 99

var originalClass = PointClass(x: 1)
var copyClass = originalClass
copyClass.x = 99

echo originalStruct.x, " ", copyStruct.x
echo originalClass.x, " ", copyClass.x
