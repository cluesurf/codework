class Main {
    static function halvings(n:Int):Int {
        var value = n;
        var steps = 0;
        while (value > 1) {
            value = Std.int(value / 2);
            steps++;
        }
        return steps;
    }

    static function main() {
        trace(halvings(16));
        trace(halvings(1));
    }
}
