import chisel3._

class ConstFactorial extends Module {
  val io = IO(new Bundle { val out = Output(UInt(16.W)) })
  // Evaluated in Scala during elaboration; emitted as constant 720 in RTL
  def factorial(n: Int): Int = (1 to n).product
  val tableValue: Int = factorial(6)
  io.out := tableValue.U(16.W)
}
