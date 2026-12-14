import chisel3._

class RegisterSwap extends Module {
  val io = IO(new Bundle {
    val aOut = Output(UInt(8.W))
    val bOut = Output(UInt(8.W))
  })
  val a = RegInit(1.U(8.W))
  val b = RegInit(2.U(8.W))
  // Register updates commit together on the rising clock edge: (1, 2) -> (2, 1)
  a := b
  b := a
  io.aOut := a
  io.bOut := b
}
