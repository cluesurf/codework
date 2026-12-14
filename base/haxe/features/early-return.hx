class Main {
    static function firstEven(numbers:Array<Int>):Int {
        for (number in numbers) {
            if (number % 2 == 0) {
                return number;
            }
        }
        return -1;
    }

    static function main() {
        trace(firstEven([1, 3, 8, 10]));
        trace(firstEven([1, 3, 5]));
    }
}
