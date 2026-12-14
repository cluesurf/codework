import scala.util.NotGiven

trait LocalOnly[T]
class ThreadLocalHandle
given LocalOnly[ThreadLocalHandle] with {}

def sendAcrossThread[T](value: T)(using NotGiven[LocalOnly[T]]): T = value

@main def run(): Unit =
  println(sendAcrossThread(99))
  // Compile-time error: sendAcrossThread(new ThreadLocalHandle)
