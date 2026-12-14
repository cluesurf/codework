@0xf0187ad9161969e7;

struct Route {
  path @0 :Text;
}

annotation route(method) :Route;

interface HealthApi {
  healthCheck @0 () -> (ok :Bool) $route(path = "/health");
}

# Compiled schema reflection reads the retained $route annotation on healthCheck.
const expectedRoutePath :Text = "/health";
