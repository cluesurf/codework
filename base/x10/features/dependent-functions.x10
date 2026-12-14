public class DependentFunctions {
    public static class Vec[T](length: Long) {
        public val data: Rail[T];

        public def this(items: Rail[T]): Vec[T]{self.length == items.size} {
            property(items.size);
            this.data = items;
        }
    }

    public static def head[T](vector: Vec[T]{self.length > 0}): T {
        return vector.data(0);
    }

    public static def main(args: Rail[String]) {
        val nonEmpty = new Vec[Long]([10, 20]);
        Console.OUT.println(head(nonEmpty));
        val empty = new Vec[Long](new Rail[Long](0));
        // head(empty); // compile-time constraint error: length == 0 does not satisfy length > 0
        Console.OUT.println("empty length=" + empty.length);
    }
}
