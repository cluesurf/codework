class SetLiterals {
    def static int uniqueTagCount() {
        val tags = #{"red", "blue", "red", "green"}
        tags.size
    }

    def static void main(String[] args) {
        println(uniqueTagCount()) // 3
    }
}
