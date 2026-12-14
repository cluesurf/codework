import scala.concurrent.{Await, ExecutionContext, Future}
import scala.concurrent.duration.*

given ExecutionContext = ExecutionContext.global

def fetchName(name: String): Future[String] =
  Future(name)

def fetchGreeting(name: String): Future[String] =
  for resolved <- fetchName(name) yield s"Hello, $resolved!"

@main def run(): Unit =
  println(Await.result(fetchGreeting("Ada"), 5.seconds))
