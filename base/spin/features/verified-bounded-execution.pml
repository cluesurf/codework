byte header[8];

active proctype PacketFilter() {
  byte i;
  byte checked = 0;
  for (i : 0 .. 7) {
    checked++
  }
  // Bounded loop always terminates within 8 iterations; unbounded loops fail -l check
  assert(checked == 8)
}
