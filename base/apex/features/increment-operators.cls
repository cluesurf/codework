public class IncrementDemo {
    public static List<Integer> step() {
        Integer counter = 5;
        Integer before = counter++;
        Integer after = ++counter;
        return new List<Integer>{ before, after, counter };
    }
}
