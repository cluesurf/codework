version 1.1

workflow clamp {
  input {
    Int value
    Int low
    Int high
  }
  if (value < low) {
    Int clamped_low = low
  }
  if (value > high) {
    Int clamped_high = high
  }
  output {
    Int result = select_first([clamped_low, clamped_high, value])
  }
}
