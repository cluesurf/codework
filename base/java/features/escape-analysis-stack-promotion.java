public class EscapeAnalysisStackPromotion {
    record Pair(int left, int right) {}

    static int sumPair(int left, int right) {
        // Non-escaping Pair is scalar-replaced onto registers/stack by the C2 JIT.
        Pair local = new Pair(left, right);
        return local.left() + local.right();
    }

    static Pair escapePair(int left, int right) {
        return new Pair(left, right);
    }

    public static void main(String[] args) {
        System.out.println(sumPair(4, 6) + " " + escapePair(4, 6));
    }
}
