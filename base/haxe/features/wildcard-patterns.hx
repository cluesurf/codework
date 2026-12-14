class Main {
    static function middle<A, B, C>(triple:{first:A, second:B, third:C}):B {
        return switch (triple) {
            case {first: _, second: value, third: _}: value;
        };
    }

    static function main() {
        trace(middle({first: 1, second: 42, third: 9}));
        trace(middle({first: "a", second: "b", third: "c"}));
    }
}
