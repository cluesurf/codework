import chisel3._

def blockScopeDemo(): (Int, Int) = {
  val total = 10
  val innerTotal = {
    val total = 25
    total
  }
  (innerTotal, total)
}
