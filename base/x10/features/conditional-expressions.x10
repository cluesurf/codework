public class ConditionalExpressions {
    public static def classify(temp: Long): String {
        val tier = temp >= 30 ? "hot" : (temp >= 15 ? "mild" : "cold");
        return tier;
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(classify(32));
        Console.OUT.println(classify(20));
        Console.OUT.println(classify(5));
    }
}
