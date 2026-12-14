import chisel3._

def parityLabel(n: Int): String = {
  val label = if (n % 2 == 0) "even" else "odd"
  label
}
