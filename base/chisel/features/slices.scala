import chisel3._

class MiddleSliceSum extends Module {
  val io = IO(new Bundle { val sum = Output(UInt(8.W)) })
  val values = VecInit(10.U(8.W), 20.U(8.W), 30.U(8.W), 40.U(8.W), 50.U(8.W))
  val middle = values.slice(1, 4)
  io.sum := middle.reduce(_ + _)
}
