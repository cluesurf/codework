import std.stdio : writeln;

struct ScopeGuard {
    string name;
    string[]* log;

    ~this() {
        if (log !is null) {
            (*log) ~= "drop:" ~ name;
        }
    }
}

void main() {
    string[] log;
    {
        auto outer = ScopeGuard("outer", &log);
        {
            auto inner = ScopeGuard("inner", &log);
        }
    }
    writeln(log);
}
