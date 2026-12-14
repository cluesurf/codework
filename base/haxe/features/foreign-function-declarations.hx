#if cpp
@:include("stdlib.h")
extern class CLib {
    @:native("abs")
    public static function abs(value:Int):Int;
}
#end

class Main {
    static function cAbs(value:Int):Int {
        #if cpp
        return CLib.abs(value);
        #else
        return value < 0 ? -value : value;
        #end
    }

    static function main() {
        trace(cAbs(-42));
        trace(cAbs(17));
    }
}
