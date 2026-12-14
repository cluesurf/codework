public class SlotBumper {
    public Integer callCounter = 0;

    public Integer getIndex() {
        callCounter++;
        return 1;
    }

    public List<Integer> bumpSlot(List<Integer> counts) {
        counts[getIndex()] += 5;
        return counts;
    }
}
