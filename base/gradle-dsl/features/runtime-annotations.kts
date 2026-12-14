@Target(AnnotationTarget.FUNCTION)
@Retention(AnnotationRetention.RUNTIME)
annotation class Route(val path: String)

class HealthController {
    @Route("/health")
    fun healthCheck(): String = "ok"
}

val method = HealthController::class.java.getDeclaredMethod("healthCheck")
val route = method.getAnnotation(Route::class.java)
println(route?.path)
