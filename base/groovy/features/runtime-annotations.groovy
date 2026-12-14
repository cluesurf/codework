import java.lang.annotation.Retention
import java.lang.annotation.RetentionPolicy

@Retention(RetentionPolicy.RUNTIME)
@interface Route {
    String path()
}

class ApiController {
    @Route(path = '/health')
    String healthCheck() {
        return 'ok'
    }
}

def method = ApiController.getDeclaredMethod('healthCheck')
def route = method.getAnnotation(Route)
assert route.path() == '/health'
println route.path()
