import java.util.List;

public class TypeInference {
    public static void main(String[] args) {
        var items = List.of(1, 2, 3);
        var doubled = items.stream().map(x -> x * 2).toList();
        var total = doubled.stream().mapToInt(Integer::intValue).sum();
        System.out.println(total);
    }
}
