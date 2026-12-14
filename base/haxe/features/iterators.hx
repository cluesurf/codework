class OddSquareIterator {
    final source:Iterator<Int>;
    var pending:Null<Int>;

    public function new(source:Iterator<Int>) {
        this.source = source;
        advance();
    }

    function advance():Void {
        pending = null;
        while (source.hasNext()) {
            final value = source.next();
            if (value % 2 != 0) {
                pending = value * value;
                return;
            }
        }
    }

    public function hasNext():Bool return pending != null;

    public function next():Int {
        final value = pending;
        advance();
        return value;
    }
}

class Main {
    static function oddSquareSum(items:Array<Int>):Int {
        var total = 0;
        for (squared in new OddSquareIterator(items.iterator())) {
            total += squared;
        }
        return total;
    }

    static function main() {
        trace(oddSquareSum([1, 2, 3, 4, 5]));
    }
}
