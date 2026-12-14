// Bounds-checked Rail view read before updating owned ArrayList
import x10.util.ArrayList;

public class MemorySafety {
    static def sumSlice(view: Rail[Long]): Long {
        var total: Long = 0;
        for (value in view) {
            total += value;
        }
        return total;
    }

    public static def main(Rail[String]) {
        val items = new ArrayList[Long]();
        items.add(2); items.add(4); items.add(6);
        val total = sumSlice(items.toRail());
        items.add(8);
        Console.OUT.println("sum=" + total + " len=" + items.size());
    }
}
