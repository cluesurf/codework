interface Ordered<T> {
    function compareTo(other:T):Int;
}

class OrderedInt implements Ordered<OrderedInt> {
    public final value:Int;
    public function new(value:Int) this.value = value;
    public function compareTo(other:OrderedInt):Int return value - other.value;
}

class OrderedText implements Ordered<OrderedText> {
    public final value:String;
    public function new(value:String) this.value = value;
    public function compareTo(other:OrderedText):Int return Reflect.compare(value, other.value);
}

class Token {
    public function new() {}
}

class Main {
    static function largest<T:Ordered<T>>(first:T, second:T):T {
        return first.compareTo(second) >= 0 ? first : second;
    }

    static function main() {
        trace(largest(new OrderedInt(7), new OrderedInt(12)).value);
        trace(largest(new OrderedText("apple"), new OrderedText("pear")).value);
        // largest(new Token(), new Token()); // Compile-time error: Token does not satisfy Ordered
    }
}
