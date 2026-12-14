class Main {
    static function oddSquares(items:Array<Int>):Map<Int, Int> {
        return [for (n in items) if (n % 2 != 0) n => n * n];
    }

    static function main() {
        final squares = oddSquares([1, 2, 3, 4, 5]);
        for (key => value in squares) {
            trace('$key => $value');
        }
    }
}
