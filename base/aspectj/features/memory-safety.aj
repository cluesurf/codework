import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class MemorySafety {
    public static int sumAndAppend() {
        List<Integer> numbers = new ArrayList<>(List.of(10, 20, 30));
        List<Integer> readOnlyView = Collections.unmodifiableList(numbers.subList(0, 3));
        int sum = 0;
        for (int value : readOnlyView) {
            sum += value;
        }
        numbers.add(40);
        return sum + numbers.get(3); // 100
    }
}
