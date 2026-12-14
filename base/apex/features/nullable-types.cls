public class NicknameLookup {
    public static String findNick(Integer id) {
        return id == 1 ? 'ada' : null;
    }

    public static Integer nickLength(Integer id) {
        String nick = findNick(id);
        if (nick == null) {
            return 0;
        }
        return nick.length();
    }
}
