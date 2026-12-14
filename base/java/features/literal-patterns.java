public class LiteralPatterns {
    static String httpLabel(int code) {
        return switch (code) {
            case 200 -> "ok";
            case 404 -> "not_found";
            case 500 -> "server_error";
            default -> "other";
        };
    }

    public static void main(String[] args) {
        System.out.println(httpLabel(200));
        System.out.println(httpLabel(404));
        System.out.println(httpLabel(418));
    }
}
