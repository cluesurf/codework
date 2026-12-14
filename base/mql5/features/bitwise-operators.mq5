void OnStart() {
   uint maskA = 0xC;
   uint maskB = 0xA;
   Print("and=", maskA & maskB, " or=", maskA | maskB,
         " xor=", maskA ^ maskB, " not=", (~maskA) & 0xF);
}
