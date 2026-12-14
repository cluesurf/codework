public class NullLiteral {
    public static String displayName(String nickname) {
        return nickname == null ? "guest" : nickname;
    }

    public static String run() {
        String nickname = null;
        return displayName(nickname); // "guest"
    }
}
