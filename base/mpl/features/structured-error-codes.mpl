// Compiling with `mplc check` emits a deterministic error code:
// error[MPL-E0308]: type mismatch: expected `Int`, found `String`
project TempoCheck {
  tempo = 120 bpm;
}

let expectedBars: Int = "abc";
