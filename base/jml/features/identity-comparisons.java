class IdentityComparisons {
    static final class Node {
        /*@ spec_public @*/ final int value;
        Node(int value) { this.value = value; }

        @Override
        public boolean equals(Object other) {
            return other instanceof Node && ((Node) other).value == value;
        }
    }

    //@ ensures \result == (left == right);
    //@ pure
    static boolean isSameIdentity(Node left, Node right) {
        return left == right;
    }

    public static void main(String[] args) {
        Node first = new Node(1);
        Node second = new Node(1);
        Node same = first;
        System.out.println(first.equals(second) + " " + isSameIdentity(first, same) + " " + isSameIdentity(first, second));
    }
}
