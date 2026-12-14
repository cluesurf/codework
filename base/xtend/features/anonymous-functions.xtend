class AnonymousFunctions {
    def static (int)=>int makeAdder(int step) {
        [int value | value + step]
    }

    def static void main(String[] args) {
        val addFive = makeAdder(5)
        println(addFive.apply(7))       // 12
        println(makeAdder(10).apply(3)) // 13
    }
}
