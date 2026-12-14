class StringLiterals {
    def static void main(String[] args) {
        val greeting = "Hello, \"world\"\n"
        println(greeting.length)        // 15
        println(greeting.endsWith("\n")) // true
        print(greeting)
    }
}
