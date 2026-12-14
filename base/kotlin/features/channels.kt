import kotlinx.coroutines.channels.Channel
import kotlinx.coroutines.launch
import kotlinx.coroutines.runBlocking

fun main() = runBlocking {
    val channel = Channel<Int>()
    launch {
        channel.send(21)
        channel.close()
    }
    val received = channel.receive()
    println(received * 2)
}
