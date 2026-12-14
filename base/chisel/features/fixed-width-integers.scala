import chisel3._

class FixedWidthRegs extends Module {
  val io = IO(new Bundle {
    val small   = Output(SInt(8.W))
    val port    = Output(UInt(16.W))
    val counter = Output(SInt(64.W))
  })
  io.small   := 127.S(8.W)
  io.port    := 65535.U(16.W)
  io.counter := 1000000000000L.S(64.W)
}

val widthsBytes = (8 / 8, 16 / 8, 64 / 8)
