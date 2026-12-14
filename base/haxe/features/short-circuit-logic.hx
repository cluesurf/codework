class Main {
    static var probeCount = 0;

    static function safeDivides(divisor:Int, dividend:Int):Bool {
        return divisor != 0 && (dividend % divisor == 0);
    }

    static function probeSideEffect():Bool {
        probeCount++;
        return true;
    }

    static function main() {
        trace(safeDivides(0, 10));
        final skipped = true || probeSideEffect();
        trace('skipped=$skipped probeCount=$probeCount');
    }
}
