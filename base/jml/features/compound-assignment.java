class CompoundAssignment {
    /*@ spec_public @*/ static int callCounter = 0;

    //@ assignable callCounter;
    //@ ensures callCounter == \old(callCounter) + 1 && \result == 1;
    static int getIndex() {
        callCounter++;
        return 1;
    }

    //@ requires counts != null && counts.length > 1;
    //@ assignable counts[1], callCounter;
    //@ ensures counts[1] == \old(counts[1]) + 5;
    static void bumpSlot(int[] counts) {
        counts[getIndex()] += 5;
    }

    public static void main(String[] args) {
        int[] counts = { 10, 20 };
        bumpSlot(counts);
        System.out.println(counts[0] + ", " + counts[1] + " calls=" + callCounter);
    }
}
