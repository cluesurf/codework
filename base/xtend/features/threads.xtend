import java.util.List

class ThreadsDemo {
    def static int threadedSum(List<Integer> left, List<Integer> right) {
        val partials = newIntArrayOfSize(2)
        val firstWorker = new Thread([
            partials.set(0, left.fold(0)[sum, value | sum + value])
        ])
        val secondWorker = new Thread([
            partials.set(1, right.fold(0)[sum, value | sum + value])
        ])
        firstWorker.start()
        secondWorker.start()
        firstWorker.join()
        secondWorker.join()
        partials.get(0) + partials.get(1)
    }

    def static void main(String[] args) {
        println(threadedSum(#[1, 2, 3], #[4, 5, 6])) // 21
    }
}
