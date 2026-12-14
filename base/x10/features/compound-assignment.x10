public class CompoundAssignment {
    public static def bumpSlot(counts: Rail[Long], getIndex: () => Long) {
        counts(getIndex()) += 5;
    }

    public static def main(args: Rail[String]) {
        val counts = [10, 20];
        val callCounter = new Cell[Long](0);

        bumpSlot(counts, () => {
            callCounter() += 1;
            return 1;
        });

        Console.OUT.println("counts=[" + counts(0) + ", " + counts(1) + "] calls=" + callCounter());
    }
}
