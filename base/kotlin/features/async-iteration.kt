import kotlinx.coroutines.delay
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.flow
import kotlinx.coroutines.runBlocking

fun countUp(limit: Int): Flow<Int> = flow {
    for (value in 1..limit) {
        delay(1)
        emit(value)
    }
}

suspend fun sumAsyncStream(limit: Int): Int {
    var total = 0
    countUp(limit).collect { value ->
        total += value
    }
    return total
}

fun main() = runBlocking {
    println(sumAsyncStream(3))
    println(sumAsyncStream(0))
}
