class ExceptionsDemo {
    def static int parsePositive(String text) {
        val parsed = Integer.parseInt(text)
        if (parsed <= 0) {
            throw new IllegalArgumentException("Expected positive integer: " + text)
        }
        parsed
    }

    def static int safePositive(String text) {
        try {
            parsePositive(text)
        } catch (IllegalArgumentException error) {
            0
        }
    }

    def static void main(String[] args) {
        println(safePositive("12")) // 12
        println(safePositive("-4")) // 0
    }
}
