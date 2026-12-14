import chisel3._

def applyTwice(fn: Int => Int, value: Int): Int = fn(fn(value))

val result: Int = applyTwice(x => x + 3, 4)
