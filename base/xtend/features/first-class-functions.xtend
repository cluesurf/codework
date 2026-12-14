import java.util.List

class FirstClassFunctions {
    def static int applyAll(List<(int)=>int> operations, int initial) {
        var current = initial
        for (operation : operations) {
            current = operation.apply(current)
        }
        current
    }

    def static void main(String[] args) {
        val (int)=>int addOne = [x | x + 1]
        val (int)=>int square = [x | x * x]
        val List<(int)=>int> pipeline = #[addOne, square]
        println(applyAll(pipeline, 3)) // 16
    }
}
