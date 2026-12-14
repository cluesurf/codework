public class BlankDiscardIdentifier {
    record Pair<A, B>(A first, B second) {}

    static <A, B> B secondValue(Pair<A, B> pair) {
        return switch (pair) {
            case Pair(_, B second) -> second;
        };
    }

    public static void main(String[] args) {
        System.out.println(secondValue(new Pair<>(10, 42)));
        System.out.println(secondValue(new Pair<>("skip", "keep")));
    }
}
