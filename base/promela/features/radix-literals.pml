init {
  int decimalVal = 42;
  int hexVal = 0x2A;
  int octalVal = 0;
  int binaryVal = 0;
  c_code {
    Pinit->octalVal = 052;
    Pinit->binaryVal = 0b101010;
  };
  assert(decimalVal == hexVal);
  assert(octalVal == 42 && binaryVal == 42);
}
