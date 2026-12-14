$version: "2.0"

namespace example.web

@trait(selector: "operation")
structure route {
    @required
    path: String
}

@route(path: "/health")
operation HealthCheck {
    output := {
        @required
        status: String = "ok"
    }
}
