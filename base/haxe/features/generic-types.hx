class Main {
    static function firstOrDefault<T>(items:Array<T>, fallback:T):T {
        return items.length > 0 ? items[0] : fallback;
    }

    static function main() {
        trace(firstOrDefault([10, 20], 0));
        trace(firstOrDefault([], "none"));
    }
}
