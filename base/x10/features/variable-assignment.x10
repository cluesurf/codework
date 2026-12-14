public class VariableAssignment {
    public static def finalScore(): Long {
        var score: Long = 10;
        score = score + 15;
        score = 40;
        return score;
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(finalScore());
    }
}
