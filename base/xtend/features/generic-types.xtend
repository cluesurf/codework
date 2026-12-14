import java.util.List

class GenericTypes {
    def static <T> T firstOrDefault(List<T> items, T fallback) {
        if (items.empty) fallback else items.head
    }

    def static void main(String[] args) {
        val List<String> emptyStrings = #[]
        println(firstOrDefault(#[10, 20], 0))        // 10
        println(firstOrDefault(emptyStrings, "none")) // none
    }
}
