import java.util.List

class EarlyReturn {
    def static int firstEven(List<Integer> numbers) {
        for (number : numbers) {
            if (number % 2 == 0) {
                return number
            }
        }
        return -1
    }

    def static void main(String[] args) {
        println(firstEven(#[1, 3, 8, 10])) // 8
        println(firstEven(#[1, 3, 5]))     // -1
    }
}
