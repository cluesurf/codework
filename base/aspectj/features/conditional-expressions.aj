public class ConditionalExpressions {
    public static String classify(int temp) {
        final String tier = temp >= 30 ? "hot"
            : temp >= 15 ? "mild"
            : "cold";
        return tier;
    }
}
