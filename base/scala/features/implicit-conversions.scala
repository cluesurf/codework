import scala.language.implicitConversions

case class Meters(value: Int)

given Conversion[Int, Meters] = Meters(_)

def walkDistance(distance: Meters): String = s"${distance.value}m"

@main def run(): Unit =
  println(walkDistance(5))
  println(walkDistance(Meters(12)))
