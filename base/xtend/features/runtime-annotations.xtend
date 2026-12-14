import java.lang.annotation.ElementType
import java.lang.annotation.Retention
import java.lang.annotation.RetentionPolicy
import java.lang.annotation.Target

@Retention(RetentionPolicy.RUNTIME)
@Target(ElementType.METHOD)
annotation Route {
    String path
}

class HealthController {
    @Route(path = "/health")
    def String healthCheck() {
        "ok"
    }

    def static void main(String[] args) {
        val method = typeof(HealthController).getMethod("healthCheck")
        val route = method.getAnnotation(typeof(Route))
        println(route.path) // /health
    }
}
