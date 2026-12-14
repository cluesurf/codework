import ballerina/io;

type RouteConfig record {|
    string path;
|};

annotation RouteConfig Route on function;

@Route {path: "/health"}
function healthCheck() returns string {
    return "ok";
}

public function main() {
    typedesc<any> fnType = typeof healthCheck;
    RouteConfig? route = fnType.@Route;
    if route is RouteConfig {
        io:println(route.path);
    }
}
