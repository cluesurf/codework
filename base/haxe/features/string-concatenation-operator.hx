class Main {
    static function concat(first:String, middle:String, last:String):String {
        return first + middle + last;
    }

    static function main() {
        final first = "Ada";
        final last = "Lovelace";
        final fullName = first + " " + last;
        trace(fullName);
        trace(concat("v", "", "2"));
    }
}
