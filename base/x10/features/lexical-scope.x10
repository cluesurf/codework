public class LexicalScope {
    static val base: Long = 10;

    public static def addBase(x: Long): Long {
        return x + base;
    }

    public static def runCaller(): Long {
        val base = 100;
        assert base == 100;
        return addBase(5);
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(runCaller());
    }
}
