facet class Route {
  const Str path := ""
}

class Api {
  @Route { path = "/health" }
  static Str healthCheck() { return "ok" }
}

class RuntimeAnnotations {
  static Void main() {
    route := (Route)Api#.method("healthCheck").facet(Route#)
    echo(route.path)
  }
}
