public class NullLiteral {
    public static def displayName(nickname: String): String {
        return nickname == null ? "guest" : nickname;
    }

    public static def main(args: Rail[String]) {
        val nickname: String = null;
        Console.OUT.println(displayName(nickname));
        Console.OUT.println(displayName("Ada"));
    }
}
