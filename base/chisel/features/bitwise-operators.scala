import chisel3._

class BitwiseUnit extends Module {
  val io = IO(new Bundle {
    val andOut = Output(UInt(4.W))
    val orOut  = Output(UInt(4.W))
    val xorOut = Output(UInt(4.W))
    val notOut = Output(UInt(4.W))
  })
  val maskA = "b1100".U(4.W)
  val maskB = "b1010".U(4.W)
  io.andOut := maskA & maskB
  io.orOut  := maskA | maskB
  io.xorOut := maskA ^ maskB
  io.notOut := ~maskA
}
