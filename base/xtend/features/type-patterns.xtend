class TypePatterns {
    def static int describeAny(Object value) {
        switch value {
            Integer: value * 2
            String: value.length
            default: 0
        }
    }

    def static void main(String[] args) {
        println(describeAny(21))      // 42
        println(describeAny("hello")) // 5
        println(describeAny(true))    // 0
    }
}
