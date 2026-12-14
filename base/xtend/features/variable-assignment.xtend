class VariableAssignment {
    def static int computeFinalScore() {
        var score = 10
        score = score + 15
        score = 40
        score
    }

    def static void main(String[] args) {
        println(computeFinalScore()) // 40
    }
}
