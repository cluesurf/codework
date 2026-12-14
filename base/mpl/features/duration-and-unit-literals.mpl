let timeout: Duration = 2m + 30s;
let timeoutMs: Duration<ms> = timeout.to_ms(); // 150000 ms

project Cue {
  tempo = 120 bpm;
  meter = 4/4;
  length = timeout;
}
