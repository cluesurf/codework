public class BlockScope {
    static int total = 10;

    record ScopePair(int innerTotal, int outerTotal) {}

    static ScopePair blockScopeDemo() {
        int innerTotal;
        {
            int total = 25;
            innerTotal = total;
        }
        return new ScopePair(innerTotal, total);
    }

    public static void main(String[] args) {
        ScopePair result = blockScopeDemo();
        System.out.println("(" + result.innerTotal() + ", " + result.outerTotal() + ")");
    }
}
