@0x9c4e7a2b1d8f3051;

enum ResultStatus {
  pass @0;
  buildError @1;
  runtimeError @2;
  outputMismatch @3;
  toolchainMissing @4;
  missingImplementation @5;
}

struct MachineMetadata {
  slug @0 :Text;
  label @1 :Text;
  processor @2 :Text;
  architecture @3 :Text;
  operatingSystem @4 :Text;
  memoryGigabytes @5 :UInt32;
  coreCount @6 :UInt16;
}

struct BenchmarkResult {
  schemaVersion @0 :UInt16 = 1;
  machine @1 :MachineMetadata;
  language @2 :Text;
  benchmark @3 :Text;
  status @4 :ResultStatus;
  toolchainVersion @5 :Text;
  buildMicroseconds @6 :UInt64;
  medianMicroseconds @7 :UInt64;
  minimumMicroseconds @8 :UInt64;
  maximumMicroseconds @9 :UInt64;
  meanMicroseconds @10 :UInt64;
  standardDeviationMicroseconds @11 :UInt64;
  sampleMicroseconds @12 :List(UInt64);
  peakMemoryKilobytes @13 :UInt64;
  errorMessage :union {
    none @14 :Void;
    text @15 :Text;
  }
}
