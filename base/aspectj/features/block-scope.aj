public class BlockScope {
    private static int total = 10;

    public static int[] run() {
        int innerTotal;
        {
            int total = 25;
            innerTotal = total;
        }
        return new int[] { innerTotal, total }; // { 25, 10 }
    }
}
