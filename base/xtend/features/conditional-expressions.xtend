class ConditionalExpressions {
    def static String classify(int temperature) {
        val tier = if (temperature >= 30) "hot" else if (temperature >= 15) "mild" else "cold"
        tier
    }

    def static void main(String[] args) {
        println(classify(32)) // hot
        println(classify(20)) // mild
        println(classify(5))  // cold
    }
}
