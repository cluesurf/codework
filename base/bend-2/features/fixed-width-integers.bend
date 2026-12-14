def fixed_width_report() -> U8 & U16 & I64 & U64 & U64 & U64:
  small = (127 : U8)
  port = (65535 : U16)
  counter = (1000000000000 : I64)
  (small, port, counter, 1, 2, 8)

def main() -> U8 & U16 & I64 & U64 & U64 & U64:
  fixed_width_report()
