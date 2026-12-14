typedef Named = {
    name:String,
};

typedef Aged = {
    age:Int,
};

class Main {
    static function badge(person:Named & Aged):String {
        return '${person.name} (${person.age})';
    }

    static function main() {
        trace(badge({name: "Ada", age: 36}));
        // badge({name: "Ada"}); // Compile-time error: missing field age
    }
}
