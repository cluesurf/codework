class DefiniteAssignment {
    /*@ public normal_behavior
      @   ensures score >= 50 ==> \result.equals("high");
      @   ensures score < 50 ==> \result.equals("low");
      @   pure
      @*/
    static String classifyScore(int score) {
        String status;
        if (score >= 50) {
            status = "high";
        } else {
            status = "low";
        }
        // Omitting the else assignment causes a compile-time definite-assignment error.
        return status;
    }

    public static void main(String[] args) {
        System.out.println(classifyScore(72) + " " + classifyScore(30));
    }
}
