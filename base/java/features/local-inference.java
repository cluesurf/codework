import java.util.List;

public class LocalInference {
    static int summarize() {
        var count = 42;
        var scores = List.of(1.5, 2.5);
        return count + scores.size();
    }

    public static void main(String[] args) {
        System.out.println(summarize());
    }
}
