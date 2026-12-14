public class DefiniteAssignment {
    static String classifyScore(int score) {
        String status;
        if (score >= 50) {
            status = "high";
        } else {
            status = "low";
        }
        // Omitting the else assignment triggers: variable status might not have been initialized.
        return status;
    }

    public static void main(String[] args) {
        System.out.println(classifyScore(72) + " " + classifyScore(30));
    }
}
