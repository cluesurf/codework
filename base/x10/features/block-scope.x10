import x10.util.Pair;

public class BlockScope {
    static val total: Long = 10;

    public static def blockScopeDemo(): Pair[Long, Long] {
        var innerTotal: Long = 0;
        {
            val total = 25;
            innerTotal = total;
        }
        return Pair[Long, Long](innerTotal, total);
    }

    public static def main(args: Rail[String]) {
        val result = blockScopeDemo();
        Console.OUT.println("(" + result.first + ", " + result.second + ")");
    }
}
