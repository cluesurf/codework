init {
  byte samples[3];
  byte hitLow = 0; byte hitHigh = 0; byte i; byte coveragePct;
  samples[0] = 1; samples[1] = 2; samples[2] = 6;
  for (i : 0 .. 2) {
    if
    :: samples[i] <= 3 -> hitLow = 1
    :: samples[i] >= 4 && samples[i] <= 7 -> hitHigh = 1
    fi
  }
  coveragePct = (hitLow + hitHigh) * 50;
  assert(coveragePct == 100)
}
