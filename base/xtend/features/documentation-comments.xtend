class DocumentationComments {
    /**
     * Doubles the supplied integer value.
     *
     * @param n input integer value
     * @return twice the input value
     */
    def static int doubleValue(int n) {
        n * 2
    }

    def static void main(String[] args) {
        println(doubleValue(6)) // 12
    }
}
