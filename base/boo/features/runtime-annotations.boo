import System

[AttributeUsage(AttributeTargets.Method)]
class RouteAttribute(Attribute):
    [Getter(Path)]
    private final _path as string

    def constructor(path as string):
        _path = path

class HealthController:
    [Route("/health")]
    def healthCheck() as string:
        return "ok"

method = typeof(HealthController).GetMethod("healthCheck")
route = Attribute.GetCustomAttribute(method, typeof(RouteAttribute)) as RouteAttribute
print(route.Path)  # /health
