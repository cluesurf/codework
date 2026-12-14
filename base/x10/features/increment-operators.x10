public class IncrementOperators {
    public static def main(args: Rail[String]) {
        var counter: Long = 5;
        val before = counter++;
        val after = ++counter;

        Console.OUT.println("before=" + before + " after=" + after + " counter=" + counter);
    }
}
