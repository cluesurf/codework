// Bounds-checked read-only view before mutating the owned list
import java.util.Collections
import java.util.List

class MemorySafety {
    def static int sumSlice(List<Integer> view) {
        view.fold(0, [acc, value | acc + value])
    }

    def static void main(String[] args) {
        val items = newArrayList(2, 4, 6)
        val total = sumSlice(Collections.unmodifiableList(items))
        items.add(8)
        println('''sum=«total» len=«items.size»''')
    }
}
