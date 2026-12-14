public class FirstClassFunctions {
    public static def applyAll(operations: Rail[(Long) => Long], start: Long): Long {
        var current = start;
        for (operation in operations) {
            current = operation(current);
        }
        return current;
    }

    public static def main(args: Rail[String]) {
        val addOne = (x: Long) => x + 1;
        val square = (x: Long) => x * x;
        val pipeline: Rail[(Long) => Long] = [addOne, square];
        Console.OUT.println(applyAll(pipeline, 3));
    }
}
