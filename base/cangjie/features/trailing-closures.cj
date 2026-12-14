import std.collection.ArrayList

func repeatTimes(count: Int64, action: (Int64) -> Int64): ArrayList<Int64> {
    let results = ArrayList<Int64>()
    for (index in 0..count) {
        results.append(action(index))
    }
    return results
}

main() {
    let indices = repeatTimes(3) { index => index }
    let doubled = repeatTimes(3) { index => index * 2 }
    println(indices)
    println(doubled)
}
