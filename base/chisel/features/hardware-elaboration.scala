import chisel3._

class ShiftRegister(stages: Int, width: Int) extends Module {
  val io = IO(new Bundle {
    val in  = Input(UInt(width.W))
    val out = Output(UInt(width.W))
  })
  var current = io.in
  for (_ <- 0 until stages) {
    current = RegNext(current, 0.U(width.W))
  }
  io.out := current
}

// Elaborates a flat 3-stage 8-bit register chain
def makeShiftReg(): ShiftRegister = new ShiftRegister(stages = 3, width = 8)
