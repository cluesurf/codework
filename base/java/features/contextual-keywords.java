public class ContextualKeywords {
    static int contextualDemo(int input) {
        var yield = input;
        var when = 2;
        return switch (Integer.valueOf(yield)) {
            case Integer value when value > 0 -> {
                yield value * when;
            }
            default -> 0;
        };
    }

    public static void main(String[] args) {
        System.out.println(contextualDemo(5));
    }
}
