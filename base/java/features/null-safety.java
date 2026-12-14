import java.util.Optional;

public class NullSafety {
    static Optional<String> findCity(String code) {
        return "BKY".equals(code) ? Optional.of("Berkeley") : Optional.empty();
    }

    static String cityOrUnknown(String code) {
        return findCity(code).orElse("unknown");
    }

    public static void main(String[] args) {
        System.out.println(cityOrUnknown("BKY") + " " + cityOrUnknown("ZZZ"));
    }
}
