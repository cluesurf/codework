class Main {
    static function greet(name:String, punctuation:String = "!"):String {
        return 'Hello, $name$punctuation';
    }

    static function main() {
        trace(greet("Ada"));
        trace(greet("Ada", "?"));
    }
}
