public class LocalInference {
    public static def summarize(): Long {
        val count = 42;
        val scores = [1.5, 2.5];
        return count + scores.size;
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(summarize());
    }
}
