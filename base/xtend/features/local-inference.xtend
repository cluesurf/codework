class LocalInference {
    def static int summarize() {
        val count = 42
        val scores = #[1.5, 2.5]
        count + scores.size
    }

    def static void main(String[] args) {
        println(summarize()) // 44
    }
}
