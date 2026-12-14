void OnStart() {
   int fromHex = 0x2A;
   int fromBin = 0b101010;
   int fromOct = 5 * 8 + 2; // MQL5 has hex and binary literals; no octal prefix
   bool allEqual = (fromHex == 42) && (fromBin == 42) && (fromOct == 42);
   Print(fromHex, " ", fromBin, " ", fromOct, " equal=", allEqual);
}
