void OnStart() {
   int leftShift = 3 << 2;
   int arithRight = -16 >> 2;
   uint logicalRight = ((uint)-16) >> 2;
   Print(leftShift, " ", arithRight, " ", logicalRight);
}
