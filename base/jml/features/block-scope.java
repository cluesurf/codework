class BlockScope {
    /*@ spec_public @*/ static int total = 10;

    //@ ensures \result.length == 2 && \result[0] == 25 && \result[1] == 10;
    static int[] blockScopeDemo() {
        int innerTotal;
        {
            int total = 25;
            innerTotal = total;
        }
        return new int[] { innerTotal, total };
    }

    public static void main(String[] args) {
        int[] pair = blockScopeDemo();
        System.out.println(pair[0] + ", " + pair[1]);
    }
}
