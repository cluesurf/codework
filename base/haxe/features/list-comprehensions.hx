class Main {
    static function evenSquares():Array<Int> {
        return [for (n in 1...11) if (n % 2 == 0) n * n];
    }

    static function main() {
        trace(evenSquares());
    }
}
