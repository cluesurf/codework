func greet(name: String, punctuation!: String = "!"): String {
    return "Hello, ${name}${punctuation}"
}

main() {
    println(greet("Ada"))
    println(greet("Ada", punctuation: "?"))
}
