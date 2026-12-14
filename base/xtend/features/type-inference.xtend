class TypeInference {
    def static void main(String[] args) {
        val numbers = #[1, 2, 3]
        val doubled = numbers.map[it * 2]
        val total = doubled.reduce[first, second | first + second]
        println(doubled) // [2, 4, 6]
        println(total)   // 12
    }
}
