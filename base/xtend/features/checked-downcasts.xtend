class CheckedDowncasts {
    def static int stringLengthOrMinusOne(Object value) {
        try {
            (value as String).length
        } catch (ClassCastException error) {
            -1
        }
    }

    def static void main(String[] args) {
        println(stringLengthOrMinusOne("hello")) // 5
        println(stringLengthOrMinusOne(42))      // -1
    }
}
