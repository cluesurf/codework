public class SecretCounter {
    private var count: Long = 0;

    public def next(): Long {
        count++;
        return count;
    }

    public static def main(args: Rail[String]) {
        val counter = new SecretCounter();
        Console.OUT.println(counter.next());
        Console.OUT.println(counter.next());
        // counter.count outside SecretCounter -> compile error: field count is private
    }
}
