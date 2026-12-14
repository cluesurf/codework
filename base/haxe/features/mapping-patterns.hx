class Main {
    static function handle(event:{type:String, x:Int}):Int {
        return switch (event) {
            case {type: "click", x: x}: x;
            case _: -1;
        };
    }

    static function main() {
        final click = {type: "click", x: 42, y: 9};
        final hover = {type: "hover", x: 10};
        trace(handle(click));
        trace(handle(hover));
    }
}
