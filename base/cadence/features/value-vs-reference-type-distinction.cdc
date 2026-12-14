access(all) entitlement Mutate

access(all) struct PointStruct {
    access(all) var x: Int
    init(_ x: Int) { self.x = x }
}

access(all) resource PointBox {
    access(all) var x: Int
    init(_ x: Int) { self.x = x }
    access(Mutate) fun setX(_ next: Int) { self.x = next }
}

access(all) fun main(): [Int] {
    let originalStruct = PointStruct(1)
    var copyStruct = originalStruct
    copyStruct.x = 99

    let box <- create PointBox(1)
    let refA = &box as auth(Mutate) &PointBox
    let refB = refA
    refB.setX(99)
    let aliasedX = refA.x
    destroy box
    return [originalStruct.x, copyStruct.x, aliasedX]
}
