public class ConditionalExpressions {
    static String classify(int temperature) {
        final String tier = temperature >= 30 ? "hot" : temperature >= 15 ? "mild" : "cold";
        return tier;
    }

    public static void main(String[] args) {
        System.out.println(classify(32));
        System.out.println(classify(20));
        System.out.println(classify(5));
    }
}
