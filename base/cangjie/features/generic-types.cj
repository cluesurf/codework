func firstOrDefault<T>(items: Array<T>, fallback: T): T {
    if (items.size > 0) {
        return items[0]
    }
    return fallback
}

main() {
    println(firstOrDefault([10, 20], 0))
    println(firstOrDefault(Array<String>(), "none"))
}
