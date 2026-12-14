import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

public class RuntimeAnnotations {
    @Retention(RetentionPolicy.RUNTIME)
    @interface Route { String path(); }

    @Route(path = "/health")
    static String healthCheck() {
        return "ok";
    }

    public static void main(String[] args) throws NoSuchMethodException {
        Route route = RuntimeAnnotations.class
                .getDeclaredMethod("healthCheck")
                .getAnnotation(Route.class);
        System.out.println(route.path());
    }
}
