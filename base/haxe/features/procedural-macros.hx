#if macro
import haxe.macro.Context;
import haxe.macro.Expr;
#end

class GetterMacro {
    #if macro
    public static function build():Array<Field> {
        final fields = Context.getBuildFields();
        final generated:Array<Field> = [];
        for (field in fields) {
            switch (field.kind) {
                case FVar(type, _):
                    final name = field.name;
                    final getter = "get" + name.charAt(0).toUpperCase() + name.substr(1);
                    generated.push({
                        name: getter,
                        access: [APublic],
                        kind: FFun({args: [], ret: type, expr: macro return this.$name}),
                        pos: field.pos,
                    });
                default:
            }
        }
        return fields.concat(generated);
    }
    #end
}

@:build(GetterMacro.build())
class Point {
    public final x:Int;
    public final y:Int;

    public function new(x:Int, y:Int) {
        this.x = x;
        this.y = y;
    }
}

class Main {
    static function main() {
        final point = new Point(3, 8);
        trace(point.getX());
        trace(point.getY());
    }
}
