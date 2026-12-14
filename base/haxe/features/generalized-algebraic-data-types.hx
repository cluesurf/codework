enum Expr<T> {
    IntLit(value:Int):Expr<Int>;
    BoolLit(value:Bool):Expr<Bool>;
    Add(left:Expr<Int>, right:Expr<Int>):Expr<Int>;
}

class Main {
    static function eval<T>(expr:Expr<T>):T {
        return switch (expr) {
            case IntLit(value): value;
            case BoolLit(value): value;
            case Add(left, right): eval(left) + eval(right);
        };
    }

    static function main() {
        trace(eval(Add(IntLit(2), IntLit(5))));
        trace(eval(BoolLit(true)));
    }
}
