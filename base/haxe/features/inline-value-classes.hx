abstract UserId(Int) {
    public inline function new(raw:Int) {
        this = raw;
    }

    public var raw(get, never):Int;
    inline function get_raw():Int {
        return this;
    }
}

class Main {
    static function isAdmin(id:UserId):Bool {
        return id.raw == 1;
    }

    static function main() {
        trace(isAdmin(new UserId(1)));
        // isAdmin(1); // Compile-time error: Int should be UserId
    }
}
