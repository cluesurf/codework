interface Greeter {
    function greet(name:String):String;
}

class FriendlyGreeter implements Greeter {
    public function new() {}

    public function greet(name:String):String {
        return 'Hello, $name!';
    }
}

class Main {
    static function main() {
        final greeter:Greeter = new FriendlyGreeter();
        trace(greeter.greet("Ada"));
    }
}
