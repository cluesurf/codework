import chisel3._

def firstOrDefault[T](items: Seq[T], fallback: T): T =
  items.headOption.getOrElse(fallback)

val firstNum: Int = firstOrDefault(Seq(10, 20), 0)
val firstText: String = firstOrDefault(Seq.empty[String], "none")
