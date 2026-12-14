import java.util.List;

public class StructuralEquality {
    record Node(String label, List<Integer> children) {}

    public static void main(String[] args) {
        Node first = new Node("a", List.of(1, 2));
        Node second = new Node("a", List.of(1, 2));
        Node third = new Node("a", List.of(1, 3));
        System.out.println(first.equals(second) + " " + first.equals(third));
    }
}
