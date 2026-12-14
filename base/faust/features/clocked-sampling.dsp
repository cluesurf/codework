// FAUST `control(signal, clock)` evaluates `signal` only when `clock != 0` and holds
// the last sampled value at base rate (compile with `faust -es 1`).
sampleIndex = (+(1) ~ _) - 1;

data = (waveform{10, 20, 30, 40}, sampleIndex % 4) : rdtable;
mask = (waveform{1, 0, 1, 0}, sampleIndex % 4) : rdtable;

// Active sub-stream samples 10, 30; base-rate held stream is [10, 10, 30, 30]
gated = enable(data, mask);
held = control(data, mask);

process = gated, held;
