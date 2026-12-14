class Main {
    static function addFast(a:Int, b:Int):Int {
        #if js
        return js.Syntax.code("{0} + {1}", a, b);
        #elseif cpp
        return cpp.Syntax.code("{0} + {1}", a, b);
        #elseif python
        return python.Syntax.code("{0} + {1}", a, b);
        #else
        return a + b;
        #end
    }

    static function main() {
        trace(addFast(7, 5));
        trace(addFast(-3, 9));
    }
}
