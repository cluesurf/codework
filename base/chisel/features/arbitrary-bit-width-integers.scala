import chisel3._

class CustomWidthMath extends Module {
  val io = IO(new Bundle {
    val sum5  = Output(UInt(5.W))
    val wrap5 = Output(UInt(5.W))
    val s12   = Output(SInt(12.W))
  })
  io.sum5  := 12.U(5.W) + 7.U(5.W)     // 19 in 5-bit unsigned (0..31)
  io.wrap5 := 31.U(5.W) + 1.U(5.W)     // wraps at 32 -> 0 in 5 bits
  io.s12   := (-2048).S(12.W)          // exact 12-bit signed (-2048..2047)
}
