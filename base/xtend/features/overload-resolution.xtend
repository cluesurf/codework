class OverloadResolution {
    def static String describe(int value) {
        "int: " + value
    }

    def static String describe(String value) {
        "text: " + value
    }

    def static String describe(int first, int second) {
        "pair: " + (first + second)
    }

    def static void main(String[] args) {
        println(describe(42))    // int: 42
        println(describe("hi"))  // text: hi
        println(describe(3, 4))  // pair: 7
    }
}
