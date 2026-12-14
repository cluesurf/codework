public class WildcardPatterns {
    record Triple<A, B, C>(A first, B second, C third) {}

    static <A, B, C> B middle(Triple<A, B, C> triple) {
        return switch (triple) {
            case Triple(_, B second, _) -> second;
        };
    }

    public static void main(String[] args) {
        System.out.println(middle(new Triple<>(1, 42, 9)));
        System.out.println(middle(new Triple<>("a", "b", "c")));
    }
}
