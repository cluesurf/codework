class Main {
    @:generic
    static function addPair<T:Float>(left:T, right:T):Float {
        return left + right;
    }

    static function main() {
        // @:generic emits specialized concrete implementations per type argument.
        final intSum = addPair(4, 7);
        final floatSum = addPair(1.5, 3.0);
        trace(intSum);
        trace(floatSum);
    }
}
