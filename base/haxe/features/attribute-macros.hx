#if macro
import haxe.macro.Context;
import haxe.macro.Expr;
#end

class DoubleResultMacro {
    #if macro
    public static function build():Array<Field> {
        final fields = Context.getBuildFields();
        for (field in fields) {
            final tagged = field.meta != null && field.meta.filter(meta -> meta.name == "doubleResult").length > 0;
            if (!tagged) continue;
            switch (field.kind) {
                case FFun(methodDef) if (methodDef.expr != null):
                    final body = methodDef.expr;
                    methodDef.expr = macro return (function() $body)() * 2;
                default:
            }
        }
        return fields;
    }
    #end
}

@:build(DoubleResultMacro.build())
class MathOps {
    @doubleResult
    public static function add(a:Int, b:Int):Int {
        return a + b;
    }
}

class Main {
    static function main() {
        trace(MathOps.add(3, 4));
        trace(MathOps.add(5, 0));
    }
}
