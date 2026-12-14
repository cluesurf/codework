typedef Pair = {x:Int, y:Int};

class Main {
    static function inspect(pair:Pair):{sum:Int, whole:Pair} {
        return switch (pair) {
            case whole = {x: x, y: y}:
                {sum: x + y, whole: whole};
        };
    }

    static function main() {
        trace(inspect({x: 3, y: 7}));
        trace(inspect({x: 0, y: 5}));
    }
}
