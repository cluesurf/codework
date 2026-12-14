import chisel3._

class PrimeLut extends Module {
  val io = IO(new Bundle {
    val first = Output(UInt(8.W))
    val last  = Output(UInt(8.W))
  })
  val primes = VecInit(2.U(8.W), 3.U(8.W), 5.U(8.W), 7.U(8.W), 11.U(8.W))
  val count: Int = primes.length
  io.first := primes(0)
  io.last  := primes(count - 1)
}
