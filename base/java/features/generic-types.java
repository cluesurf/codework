import java.util.List;

public class GenericTypes {
    static <T> T firstOrDefault(List<T> items, T fallback) {
        return items.isEmpty() ? fallback : items.get(0);
    }

    public static void main(String[] args) {
        int firstNumber = firstOrDefault(List.of(10, 20), 0);
        String firstLabel = firstOrDefault(List.of(), "none");
        System.out.println(firstNumber + " " + firstLabel);
    }
}
