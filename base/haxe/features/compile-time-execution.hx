import haxe.macro.Expr;

class CompileTime {
    public static macro function factorial(n:Int):Expr {
        var result = 1;
        for (i in 2...(n + 1)) {
            result *= i;
        }
        return macro $v{result};
    }
}

class Main {
    static inline final FACT_6 = CompileTime.factorial(6);

    static function main() {
        trace(FACT_6);
    }
}
