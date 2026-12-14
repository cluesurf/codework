public class DisplayHelper {
    public static String displayName(String nickname) {
        if (nickname == null) {
            return 'guest';
        }
        return nickname;
    }

    public static String demo() {
        String nickname = null;
        return displayName(nickname);
    }
}
