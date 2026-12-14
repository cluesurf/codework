import haxe.macro.Expr;
#if macro
import haxe.macro.Context;
#end

typedef User = {
    id:Int,
    name:String,
};

class TypeInfo {
    public static macro function fieldNames(typePath:Expr):Expr {
        final typeName = switch (typePath.expr) {
            case EConst(CIdent(identifier)): identifier;
            default: Context.error("Expected a type identifier", typePath.pos);
        };
        final names = switch (Context.follow(Context.getType(typeName))) {
            case TAnonymous(anonymous): [for (field in anonymous.get().fields) field.name];
            case TInst(classRef, _): [for (field in classRef.get().fields.get()) field.name];
            default: Context.error("Expected struct or class type", typePath.pos);
        };
        return macro $v{names};
    }
}

class Main {
    static function main() {
        final names = TypeInfo.fieldNames(User);
        trace(names);
        trace(names.length);
    }
}
