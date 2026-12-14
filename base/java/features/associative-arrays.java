import java.util.HashMap;
import java.util.Map;

public class AssociativeArrays {
    public static void main(String[] args) {
        Map<String, Integer> scores = new HashMap<>();
        scores.put("ada", 95);
        scores.put("lin", 88);
        scores.put("sam", 91);
        scores.put("lin", 92);
        System.out.println(scores.get("lin") + " " + scores.get("ada"));
    }
}
