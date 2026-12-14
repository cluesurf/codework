class Main {
    static inline final MAX_RETRIES = 3;

    static function totalAttempts(extra:Int):Int {
        return MAX_RETRIES + extra;
    }

    static function main() {
        trace(totalAttempts(2));
    }
}
