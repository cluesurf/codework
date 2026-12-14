class Main {
    static final base = 10;

    static function addBase(x:Int):Int {
        return x + base;
    }

    static function caller():Int {
        final base = 100;
        return addBase(5);
    }

    static function main() {
        trace(caller());
    }
}
