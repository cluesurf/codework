extend String {
    public func words(): Array<String> {
        return this.split(" ", removeEmpty: true)
    }
}

main() {
    let parts = "alpha beta gamma".words()
    println(parts.size)
    println(String.join(parts, delimiter: ", "))
}
