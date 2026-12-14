import std.stdio : writeln;
import std.traits : getUDAs;

struct Route {
    string path;
}

@Route("/health")
string healthCheck() {
    return "ok";
}

string routePathOf(alias symbol)() {
    enum Route[] routes = [getUDAs!(symbol, Route)];
    static assert(routes.length == 1);
    return routes[0].path;
}

void main() {
    string[string] routeTable = [
        "healthCheck": routePathOf!healthCheck(),
    ];
    writeln(routeTable["healthCheck"]);
}
