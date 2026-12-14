class BooleanValues {
    def static void main(String[] args) {
        val boolean isReady = true
        val boolean hasError = false
        val canProceed = isReady && !hasError
        val blocked = !isReady || hasError
        val comparison = false || (3 > 5)
        // if (1) println("no") // compile error: cannot convert from int to boolean
        println(canProceed) // true
        println(blocked)    // false
        println(comparison) // false
    }
}
