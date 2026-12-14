import x10.util.ArrayList;

public class ConditionalStatements {
    public static def recordSign(n: Long, log: ArrayList[String]) {
        if (n > 0) {
            log.add("pos");
        } else if (n == 0) {
            log.add("zero");
        } else {
            log.add("neg");
        }
    }

    public static def main(args: Rail[String]) {
        val log = new ArrayList[String]();
        recordSign(4, log);
        recordSign(0, log);
        recordSign(-9, log);
        Console.OUT.println(log);
    }
}
