#if macro
import haxe.macro.Context;
import haxe.macro.Expr;
#end

class CsvSchema {
    #if macro
    public static function build(sample:String):Array<Field> {
        final rows = sample.split("\n");
        final headers = rows[0].split(",");
        final values = rows[1].split(",");
        final fields = Context.getBuildFields();
        final pos = Context.currentPos();
        for (i in 0...headers.length) {
            final prop = headers[i].charAt(0).toUpperCase() + headers[i].substr(1);
            final parsedInt = Std.parseInt(values[i]);
            final type = parsedInt != null ? (macro :Int) : (macro :String);
            final init = parsedInt != null ? (macro $v{parsedInt}) : (macro $v{values[i]});
            fields.push({name: prop, access: [APublic], kind: FVar(type, init), pos: pos});
        }
        return fields;
    }
    #end
}

@:build(CsvSchema.build("name,age\nAda,36"))
class PersonRow {
    public function new() {}
}

class Main {
    static function main() {
        final firstRow = new PersonRow();
        trace(firstRow.Name + ":" + firstRow.Age);
        // firstRow.UnknownField; // Compile-time error: PersonRow has no field UnknownField
    }
}
