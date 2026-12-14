OPENQASM 3.0;

int[32] total = 10;
int[32] innerTotal = 0;

{
  int[32] total = 25;
  innerTotal = total;
}

array[int[32], 2] result = {innerTotal, total};
