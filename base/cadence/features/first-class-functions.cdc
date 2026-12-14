access(all) fun addOne(_ x: Int): Int {
    return x + 1
}

access(all) fun square(_ x: Int): Int {
    return x * x
}

access(all) fun applyAll(_ ops: [fun (Int): Int], _ initial: Int): Int {
    var current = initial
    for op in ops {
        current = op(current)
    }
    return current
}

access(all) fun main(): Int {
    let pipeline: [fun (Int): Int] = [addOne, square]
    return applyAll(pipeline, 3)
}
