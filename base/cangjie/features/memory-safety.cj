import std.collection.ArrayList

func sumSlice(slice: Array<Int64>): Int64 {
    var total: Int64 = 0
    for (item in slice) {
        total += item
    }
    return total
}

main() {
    let values = ArrayList<Int64>([10, 20, 30])
    let total = sumSlice(values.toArray())
    values.add(total)
    println("sum=${total}, len=${values.size}")
}
