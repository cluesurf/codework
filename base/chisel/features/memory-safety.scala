import chisel3._

// Elaborated Chisel RTL uses fixed static registers with zero heap or GC
class StaticVectorSum extends Module {
  val io = IO(new Bundle {
    val writeVal = Input(UInt(8.W))
    val sum      = Output(UInt(10.W))
  })
  val regs = RegInit(VecInit(10.U(8.W), 20.U(8.W), 30.U(8.W)))
  val readSum = regs.reduce(_ +& _)
  io.sum := readSum
  regs(0) := io.writeVal
}
