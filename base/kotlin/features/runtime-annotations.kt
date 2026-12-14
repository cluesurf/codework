@Target(AnnotationTarget.FUNCTION)
@Retention(AnnotationRetention.RUNTIME)
annotation class Route(val path: String)

class Api {
    @Route("/health")
    fun healthCheck(): String = "ok"
}

fun main() {
    val method = Api::class.java.getDeclaredMethod("healthCheck")
    val route = method.getAnnotation(Route::class.java)
    println(route?.path)
}
