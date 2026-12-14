import std.array : join;
import std.conv : to;
import std.stdio : writeln;

struct DynamicProxy {
    string opDispatch(string methodName, Args...)(Args arguments) const {
        string[] parts;
        static foreach (argument; arguments) {
            parts ~= to!string(argument);
        }
        return "called:" ~ methodName ~ "(" ~ parts.join(", ") ~ ")";
    }
}

void main() {
    DynamicProxy proxy;
    writeln(proxy.fetchUser(42));
    writeln(proxy.ping());
}
