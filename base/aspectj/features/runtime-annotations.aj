import java.lang.annotation.*;

@Retention(RetentionPolicy.RUNTIME)
@Target(ElementType.METHOD)
@interface Route {
    String value();
}

public class RuntimeAnnotations {
    @Route("/health")
    public String healthCheck() {
        return "ok";
    }

    public static String readPath() throws Exception {
        Route route = RuntimeAnnotations.class
            .getMethod("healthCheck")
            .getAnnotation(Route.class);
        return route.value(); // "/health"
    }
}
