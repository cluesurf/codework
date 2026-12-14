class Box<T> {
    public final value:T;

    public function new(value:T) {
        this.value = value;
    }
}

class Main {
    static function sameRuntimeBox():Bool {
        final intBox = new Box<Int>(1);
        final stringBox = new Box<String>("a");
        return Type.getClass(intBox) == Type.getClass(stringBox);
    }

    static function main() {
        trace(sameRuntimeBox());
    }
}
