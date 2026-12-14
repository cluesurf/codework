#if macro
import haxe.macro.Context;
import haxe.macro.Expr;
import haxe.macro.TypeTools;
#end

class FixedVecBuilder {
    #if macro
    public static function build():ComplexType {
        return switch (Context.getLocalType()) {
            case TInst(_, [element, TInst(_.get() => {kind: KExpr({expr: EConst(CInt(raw))})}, _)]):
                final length = Std.parseInt(raw);
                final elementType = TypeTools.toComplexType(element);
                final listType = TPath({pack: [], name: "Array", params: [TPType(elementType)]});
                final name = 'FixedVec_$length';
                if (length <= 0) Context.error("FixedVec length must be > 0", Context.currentPos());
                Context.defineType({
                    pack: [],
                    name: name,
                    pos: Context.currentPos(),
                    kind: TDClass(),
                    fields: (macro class {
                        final data:$listType;
                        public function new(items:$listType) this.data = items;
                        public function len():Int return $v{length};
                        public function head():$elementType return data[0];
                    }).fields,
                });
                TPath({pack: [], name: name});
            default:
                Context.error("Expected FixedVec<T, @:const N>", Context.currentPos());
        };
    }
    #end
}

@:genericBuild(FixedVecBuilder.build())
class FixedVec<T, @:const N:Int> {}

class Main {
    static function main() {
        final vector = new FixedVec<Int, 3>([1, 2, 3]);
        trace(vector.len() + " head=" + vector.head());
    }
}
