import java.util.List

class CompoundAssignment {
    var int callCounter = 0

    def void bumpSlot(List<Integer> counts, ()=>int getIndex) {
        val index = getIndex.apply()
        var value = counts.get(index)
        value += 5
        counts.set(index, value)
    }

    def static void main(String[] args) {
        val demo = new CompoundAssignment
        val counts = newArrayList(10, 20)
        demo.bumpSlot(counts) [
            demo.callCounter += 1
            1
        ]
        println(counts)           // [10, 25]
        println(demo.callCounter) // 1
    }
}
