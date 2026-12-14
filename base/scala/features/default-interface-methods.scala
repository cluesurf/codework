trait Greeter:
  def name(): String
  def welcome(): String = s"Hello, ${name()}"

class PlainGreeter(person: String) extends Greeter:
  def name(): String = person

class FormalGreeter(person: String) extends Greeter:
  def name(): String = person
  override def welcome(): String = s"Greetings, Dr. ${name()}"

@main def run(): Unit =
  println(PlainGreeter("Mia").welcome())
  println(FormalGreeter("Mia").welcome())
