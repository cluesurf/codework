import chisel3._

def makeAdder(step: Int): Int => Int = (x: Int) => x + step

val addFive: Int => Int = makeAdder(5)
val result: Int = addFive(7)
