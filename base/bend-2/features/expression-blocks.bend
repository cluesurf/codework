def compute_area() -> U64:
  area = do:
    width = 6
    height = 7
    width * height
  # `width` and `height` are out of scope outside the `do` block.
  area

def main() -> U64:
  compute_area()
