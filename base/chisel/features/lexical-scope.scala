import chisel3._

object LexicalScopeDemo {
  val base = 10
  def addBase(x: Int): Int = x + base
  def caller(): Int = {
    val base = 100
    addBase(5)
  }
}
