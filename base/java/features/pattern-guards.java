public class PatternGuards {
    record Pair(int x, int y) {}

    static String comparePair(Pair pair) {
        return switch (pair) {
            case Pair(int x, int y) when x == y -> "equal";
            case Pair(int x, int y) when x > y -> "greater";
            case Pair(int x, int y) -> "less";
        };
    }

    public static void main(String[] args) {
        System.out.println(comparePair(new Pair(3, 3)));
        System.out.println(comparePair(new Pair(5, 2)));
        System.out.println(comparePair(new Pair(1, 4)));
    }
}
