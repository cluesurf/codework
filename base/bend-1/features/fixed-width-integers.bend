# Bend 1 native integers are fixed-width 24-bit words: i24 and u24 (3 bytes each).
def main:
  small = +127
  port = 65535
  counter_hi = 59604
  counter_lo = 10846208
  bytes_per_word = 3
  return (small, port, counter_hi, counter_lo, bytes_per_word)
