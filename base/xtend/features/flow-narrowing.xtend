class FlowNarrowing {
    def static int measure(Object value) {
        if (value instanceof String) {
            value.length
        } else if (value instanceof Number) {
            value.intValue
        } else {
            0
        }
    }

    def static void main(String[] args) {
        println(measure("ada")) // 3
        println(measure(42))    // 42
    }
}
