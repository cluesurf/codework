import java.util.List

class IteratorLoops {
    def static int totalChars(List<String> words) {
        var total = 0
        for (word : words) {
            total += word.length
        }
        total
    }

    def static void main(String[] args) {
        println(totalChars(#["ant", "bear", "cat"])) // 10
        println(totalChars(#[]))                     // 0
    }
}
