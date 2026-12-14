class Main {
    static function bumpSlot(counts:Array<Int>, getIndex:() -> Int):Void {
        counts[getIndex()] += 5;
    }

    static function main() {
        final counts = [10, 20];
        var callCounter = 0;
        bumpSlot(counts, () -> {
            callCounter++;
            return 1;
        });
        trace(counts);
        trace(callCounter);
    }
}
