contract SlotCounter {
    counts: map<Int, Int>;
    callCounter: Int as uint32 = 0;

    fun getIndex(): Int {
        self.callCounter += 1;
        return 0;
    }

    fun bumpSlot() {
        let idx: Int = self.getIndex();
        let cur: Int = self.counts.get(idx) ?? 0;
        cur += 5;
        self.counts.set(idx, cur);
    }
}
