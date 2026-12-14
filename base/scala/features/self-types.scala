trait Named:
  def name: String

trait Loggable:
  this: Named =>
  def formatLog(): String = s"[$name] ready"

class Service(val name: String) extends Named, Loggable

@main def run(): Unit =
  println(Service("api").formatLog())
