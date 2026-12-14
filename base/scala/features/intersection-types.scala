trait Named:
  def name: String

trait Aged:
  def age: Int

def badge(person: Named & Aged): String =
  s"${person.name} (${person.age})"

case class Person(name: String, age: Int) extends Named, Aged

@main def run(): Unit =
  println(badge(Person("Ada", 36)))
