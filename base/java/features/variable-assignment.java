public class VariableAssignment {
    static int computeScore() {
        int score = 10;
        score = score + 15;
        score = 40;
        return score;
    }

    public static void main(String[] args) {
        System.out.println(computeScore());
    }
}
