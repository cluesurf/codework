class LexicalScope {
    val int base = 10

    def int addBase(int x) {
        x + base
    }

    def int callWithShadowedLocal() {
        val base = 100
        if (base > 0) addBase(5) else 0
    }

    def static void main(String[] args) {
        val demo = new LexicalScope
        println(demo.callWithShadowedLocal()) // 15
    }
}
