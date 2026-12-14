public class AnonymousFunctions {
    public static def makeAdder(step: Long): (Long) => Long {
        return (value: Long) => value + step;
    }

    public static def main(args: Rail[String]) {
        val addFive = makeAdder(5);
        Console.OUT.println(addFive(7));
        Console.OUT.println(makeAdder(10)(3));
    }
}
