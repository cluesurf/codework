func scopedSum(): Int64 {
    let left = spawn { 2 * 21 }
    let right = spawn { 1 + 1 }
    try {
        return left.get() + right.get()
    } finally {
        left.cancel()
        right.cancel()
    }
}

main() {
    println(scopedSum())
}
