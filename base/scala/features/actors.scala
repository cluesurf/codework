//> using dep org.apache.pekko::pekko-actor-typed:1.1.2
import org.apache.pekko.actor.typed.{ActorRef, ActorSystem, Behavior, Scheduler}
import org.apache.pekko.actor.typed.scaladsl.Behaviors, org.apache.pekko.actor.typed.scaladsl.AskPattern.*
import org.apache.pekko.util.Timeout
import scala.concurrent.Await, scala.concurrent.duration.*

enum CounterCommand:
  case Increment
  case GetCount(replyTo: ActorRef[Int])

object CounterActor:
  def apply(count: Int = 0): Behavior[CounterCommand] =
    Behaviors.receiveMessage {
      case CounterCommand.Increment => apply(count + 1)
      case CounterCommand.GetCount(replyTo) =>
        replyTo ! count
        Behaviors.same
    }

@main def run(): Unit =
  val system = ActorSystem(CounterActor(), "counter")
  given Scheduler = system.scheduler
  given Timeout = 3.seconds
  system ! CounterCommand.Increment
  system ! CounterCommand.Increment
  println(Await.result(system.ask(replyTo => CounterCommand.GetCount(replyTo)), 3.seconds))
  system.terminate()
