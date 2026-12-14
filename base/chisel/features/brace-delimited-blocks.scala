import chisel3._

def clamp(value: Int, low: Int, high: Int): Int = {
  if (value < low) {
    low
  } else if (value > high) {
    high
  } else {
    value
  }
}
