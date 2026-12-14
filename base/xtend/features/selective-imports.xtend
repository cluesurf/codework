import static java.lang.Math.min
import static java.lang.Math.max

class SelectiveImports {
    def static void main(String[] args) {
        println(min(3, 7)) // 3
        println(max(3, 7)) // 7
        // abs(-3) // compile error: abs was not imported
    }
}
