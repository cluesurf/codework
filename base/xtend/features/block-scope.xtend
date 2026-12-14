import org.eclipse.xtext.xbase.lib.Pair

class BlockScope {
    val int total = 10

    def Pair<Integer, Integer> blockScopeDemo() {
        val innerTotal = {
            val total = 25
            total
        }
        innerTotal -> total
    }

    def static void main(String[] args) {
        val result = new BlockScope().blockScopeDemo()
        println(result.key + ", " + result.value) // 25, 10
    }
}
