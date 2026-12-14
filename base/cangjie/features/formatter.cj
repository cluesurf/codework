// Format source files deterministically with the official formatter:
// cjfmt -f formatter.cj -o formatter.cj
func greet(name: String): String {
    return "Hello, ${name}!"
}

main() {
    println(greet("Ada"))
}
