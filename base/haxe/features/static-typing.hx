class Main {
    static function lineTotal(unitPrice:Int, quantity:Int):Int {
        return unitPrice * quantity;
    }

    static function main() {
        trace(lineTotal(15, 3));
        // lineTotal("15", 3); // Compile-time error: String should be Int
    }
}
