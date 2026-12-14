int probeCount = 0;

bool ProbeSideEffect() {
   probeCount++;
   return true;
}

bool SafeDivides(int divisor, int dividend) {
   return divisor != 0 && (dividend % divisor == 0);
}

void OnStart() {
   bool ok = SafeDivides(0, 10);
   bool skipped = true || ProbeSideEffect();
   Print("ok=", ok, " skipped=", skipped, " probes=", probeCount);
}
