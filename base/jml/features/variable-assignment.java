class VariableAssignment {
    //@ ensures \result == 40;
    //@ pure
    static int updateScore() {
        int score = 10;
        score = score + 15;
        //@ assert score == 25;
        score = 40;
        return score;
    }

    public static void main(String[] args) {
        System.out.println(updateScore());
    }
}
