abstract Meters(Int) {
    public inline function new(value:Int) {
        this = value;
    }

    @:from
    public static inline function fromInt(value:Int):Meters {
        return new Meters(value);
    }

    public inline function toInt():Int {
        return this;
    }
}

class Main {
    static function walkDistance(distance:Meters):String {
        return '${distance.toInt()}m';
    }

    static function main() {
        trace(walkDistance(5));
        trace(walkDistance(new Meters(12)));
    }
}
