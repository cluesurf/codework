public class PatternMatching {
    static String classifyScore(Integer score) {
        return switch (score) {
            case 100 -> "perfect";
            case Integer n when n >= 80 && n <= 99 -> "strong";
            case Integer n when n >= 60 && n <= 79 -> "passing";
            default -> "retry";
        };
    }

    public static void main(String[] args) {
        for (int score : new int[] { 100, 88, 65, 42 }) {
            System.out.println(score + " -> " + classifyScore(score));
        }
    }
}
