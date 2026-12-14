import x10.util.ArrayList;

public class ReifiedParameters {
    public static def filterByType[T](items: Rail[Any]): ArrayList[T] {
        val matches = new ArrayList[T]();
        for (item in items) {
            if (item instanceof T) {
                matches.add(item as T);
            }
        }
        return matches;
    }

    public static def main(args: Rail[String]) {
        val mixed: Rail[Any] = [1 as Any, "red", 2, "blue"];
        Console.OUT.println(filterByType[String](mixed));
        Console.OUT.println(filterByType[Long](mixed));
    }
}
