import kotlinx.coroutines.async
import kotlinx.coroutines.coroutineScope
import kotlinx.coroutines.runBlocking

suspend fun scopedSum(): Int = coroutineScope {
    val first = async { 2 * 21 }
    val second = async { 1 + 1 }
    first.await() + second.await()
}

fun main() = runBlocking {
    println(scopedSum())
}
