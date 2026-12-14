public class IdentityComparisons {
    record Node(int id) {}

    public static void main(String[] args) {
        Node first = new Node(1);
        Node second = new Node(1);
        Node same = first;
        System.out.println("same_id=" + (first == same));
        System.out.println("diff_id=" + (first == second) + " equal=" + first.equals(second));
    }
}
