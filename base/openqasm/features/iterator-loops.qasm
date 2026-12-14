OPENQASM 3.0;

// Word lengths for ["ant", "bear", "cat"]
array[int[32], 3] wordLengths = {3, 4, 3};
int[32] totalChars = 0;

for int[32] length in wordLengths {
  totalChars += length;
}
