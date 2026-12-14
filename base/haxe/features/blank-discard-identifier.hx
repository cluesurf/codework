class Main {
    static function secondValue<A, B>(pair:{first:A, second:B}):B {
        return switch (pair) {
            case {first: _, second: value}: value;
        };
    }

    static function main() {
        trace(secondValue({first: 10, second: 42}));
        trace(secondValue({first: "skip", second: "keep"}));
    }
}
