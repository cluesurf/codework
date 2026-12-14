class PatternMatching {
    def static String classifyScore(int score) {
        switch score {
            case 100: "perfect"
            case (80..99).contains(score): "strong"
            case (60..79).contains(score): "passing"
            default: "retry"
        }
    }

    def static void main(String[] args) {
        println(classifyScore(100)) // perfect
        println(classifyScore(88))  // strong
        println(classifyScore(65))  // passing
        println(classifyScore(42))  // retry
    }
}
