func sumSpawnedProducts(): Int64 {
    let first: Future<Int64> = spawn {
        return 6 * 7
    }
    let second: Future<Int64> = spawn {
        return 3 * 5
    }
    return first.get() + second.get()
}

main() {
    println(sumSpawnedProducts())
}
