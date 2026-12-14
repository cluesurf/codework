class StepRange {
    var current:Int;
    final stop:Int;
    final step:Int;

    public function new(start:Int, stop:Int, step:Int) {
        this.current = start;
        this.stop = stop;
        this.step = step;
    }

    public function hasNext():Bool return current <= stop;

    public function next():Int {
        final value = current;
        current += step;
        return value;
    }
}

class Main {
    static function sumEvenRange(start:Int, stop:Int, step:Int):Int {
        var total = 0;
        for (value in new StepRange(start, stop, step)) {
            total += value;
        }
        return total;
    }

    static function main() {
        trace(sumEvenRange(2, 10, 2));
    }
}
