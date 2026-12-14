# Bend 2 uses the `n` suffix for Peano Nat literals and explicit typed numeric values.
def inspect_literals() -> Nat & U8 & I64 & F32:
  peano = 3n
  small = (255 : U8)
  wide = (1000 : I64)
  ratio = (0.5 : F32)
  (peano, small, wide, ratio)

def main() -> U64 & U64 & U64:
  # Byte widths for U8, I64, and F32 respectively.
  (1, 8, 4)
