public class ValueVsReference {
    static struct PointStruct(x: Long) {
        public def this(x: Long) {
            property(x);
        }
    }

    static class PointClass {
        public var x: Long;

        public def this(x: Long) {
            this.x = x;
        }
    }

    public static def main(args: Rail[String]) {
        val originalStruct = PointStruct(1);
        var copyStruct = originalStruct;
        copyStruct = PointStruct(99);

        val originalClass = new PointClass(1);
        val copyClass = originalClass;
        copyClass.x = 99;

        Console.OUT.println("struct: original=" + originalStruct.x + " copy=" + copyStruct.x);
        Console.OUT.println("class: original=" + originalClass.x + " copy=" + copyClass.x);
    }
}
