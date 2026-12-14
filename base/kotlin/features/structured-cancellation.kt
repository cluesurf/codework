import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.coroutineScope
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import kotlinx.coroutines.runBlocking

fun main() = runBlocking {
    var slowCancelled = false
    try {
        coroutineScope {
            launch {
                try { delay(5_000) }
                catch (cancel: CancellationException) {
                    slowCancelled = true
                    throw cancel
                }
            }
            launch { error("fast failure") }
        }
    } catch (_: IllegalStateException) { }
    println("slowCancelled=$slowCancelled")
}
