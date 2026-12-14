import chisel3._
import chisel3.simulator.EphemeralSimulator._

class Adder extends Module {
  val io = IO(new Bundle {
    val a   = Input(UInt(8.W))
    val b   = Input(UInt(8.W))
    val out = Output(UInt(8.W))
  })
  io.out := io.a + io.b
}

object AdderTest extends App {
  simulate(new Adder) { dut =>
    dut.io.a.poke(2.U); dut.io.b.poke(3.U)
    dut.io.out.expect(5.U)
  }
}
