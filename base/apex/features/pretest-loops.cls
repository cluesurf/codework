public class HalvingCounter {
    public static Integer halvings(Integer n) {
        Integer steps = 0;
        while (n > 1) {
            n = n / 2;
            steps++;
        }
        return steps;
    }
}
