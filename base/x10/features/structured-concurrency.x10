public class StructuredConcurrency {
    public static def scopedSum(): Long {
        val results = new Rail[Long](2);
        finish {
            async { results(0) = 2 * 21; }
            async { results(1) = 1 + 1; }
        }
        return results(0) + results(1);
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(scopedSum());
    }
}
