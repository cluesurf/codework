public class ContinueDemo {
    public static def sumPositive(items: Rail[Long]): Long {
        var total: Long = 0;
        for (item in items) {
            if (item < 0) {
                continue;
            }
            total += item;
        }
        return total;
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(sumPositive([3, -1, 4, -2, 5]));
        Console.OUT.println(sumPositive([-5, -1]));
    }
}
