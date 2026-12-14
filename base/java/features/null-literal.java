public class NullLiteral {
    static String displayName(String nickname) {
        return nickname == null ? "guest" : nickname;
    }

    public static void main(String[] args) {
        String nickname = null;
        System.out.println(displayName(nickname) + " " + displayName("Ada"));
    }
}
