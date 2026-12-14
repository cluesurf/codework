namespace Example {
    function BumpSlot(counts : Int[], getIndex : Unit -> Int) : (Int[], Int) {
        mutable updated = counts;
        mutable callCounter = 0;
        let index = getIndex();
        set callCounter += 1;
        mutable slotValue = updated[index];
        set slotValue += 5;
        set updated w/= index <- slotValue;
        return (updated, callCounter);
    }

    @EntryPoint()
    function Main() : (Int[], Int) {
        return BumpSlot([10, 20], () -> 1);
    }
}
