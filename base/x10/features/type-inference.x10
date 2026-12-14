public class TypeInference {
    public static def main(args: Rail[String]) {
        val numbers = [1, 2, 3];
        val doubled = new Rail[Long](numbers.size, (i: Long) => numbers(i) * 2);
        var total = 0;
        for (value in doubled) {
            total += value;
        }
        Console.OUT.println(total);
    }
}
