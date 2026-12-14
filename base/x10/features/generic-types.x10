public class GenericTypes {
    public static def firstOrDefault[T](items: Rail[T], fallback: T): T {
        return items.size > 0 ? items(0) : fallback;
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(firstOrDefault([10, 20], 0));
        Console.OUT.println(firstOrDefault(new Rail[String](0), "none"));
    }
}
