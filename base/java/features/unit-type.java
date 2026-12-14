public class UnitType {
    static Void recordPing() {
        return null;
    }

    static boolean verifyUnit() {
        Void done = recordPing();
        return done == null;
    }

    public static void main(String[] args) {
        System.out.println(verifyUnit());
    }
}
