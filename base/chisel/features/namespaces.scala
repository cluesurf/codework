import chisel3._

object csv {
  def format(x: String): String = s"\"$x\""
}

object tsv {
  def format(x: String): String = s"$x\t"
}

val both: (String, String) = (csv.format("a"), tsv.format("a"))
