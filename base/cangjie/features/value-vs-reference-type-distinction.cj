struct PointStruct {
    public PointStruct(public var x: Int64) {}
}

class PointClass {
    public PointClass(public var x: Int64) {}
}

main() {
    let originalStruct = PointStruct(1)
    var copyStruct = originalStruct
    copyStruct.x = 99

    let originalClass = PointClass(1)
    let copyClass = originalClass
    copyClass.x = 99

    println("struct: original=${originalStruct.x}, copy=${copyStruct.x}")
    println("class: original=${originalClass.x}, copy=${copyClass.x}")
}
