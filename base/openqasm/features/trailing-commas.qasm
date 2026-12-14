OPENQASM 3.0;

array[int[32], 3] colorCodes = {
  1,
  2,
  3,
};

def joinTwo(
  int[32] first,
  int[32] second,
) -> int[32] {
  return first * 10 + second;
}

int[32] combined = joinTwo(colorCodes[0], colorCodes[1],);
