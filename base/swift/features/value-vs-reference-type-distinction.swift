struct PointStruct {
    var x: Int
}

final class PointClass {
    var x: Int
    init(x: Int) { self.x = x }
}

let originalStruct = PointStruct(x: 1)
var copyStruct = originalStruct
copyStruct.x = 99

let originalClass = PointClass(x: 1)
let copyClass = originalClass
copyClass.x = 99

print(originalStruct.x, copyStruct.x)
print(originalClass.x, copyClass.x)
