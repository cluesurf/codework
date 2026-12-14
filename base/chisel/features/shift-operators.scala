import chisel3._

class ShiftUnit extends Module {
  val io = IO(new Bundle {
    val leftOut    = Output(UInt(8.W))
    val arithRight = Output(SInt(32.W))
    val logicRight = Output(UInt(32.W))
  })
  io.leftOut    := 3.U(8.W) << 2
  io.arithRight := (-16).S(32.W) >> 2
  io.logicRight := (-16).S(32.W).asUInt >> 2
}
