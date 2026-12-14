package demo

import java.util.List
import static extension demo.StringExtensions.*

class StringExtensions {
    def static List<String> words(String text) {
        text.split(" ").toList
    }
}

class ExtensionFunctions {
    def static void main(String[] args) {
        val parts = "alpha beta gamma".words()
        println(parts)      // [alpha, beta, gamma]
        println(parts.size) // 3
    }
}
