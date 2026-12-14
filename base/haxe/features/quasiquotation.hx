import haxe.macro.Expr;
#if macro
import haxe.macro.ExprTools;
#end

class QuoteMacro {
    public static macro function scaleBy(scale:Int, target:Expr):Expr {
        final quoted = macro $v{scale} * $target;
        trace(ExprTools.toString(quoted));
        return quoted;
    }
}

class Main {
    static function main() {
        final x = 5;
        final result = QuoteMacro.scaleBy(3, x);
        trace(result);
    }
}
