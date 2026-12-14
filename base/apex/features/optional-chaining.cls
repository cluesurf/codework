public class UserCity {
    public class Profile { public String city; }
    public class UserRecord { public Profile profile; }

    public static String cityOf(UserRecord user) {
        return user?.profile?.city ?? 'unknown';
    }
}
