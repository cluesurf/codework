@0xb719e4a0c36d8245;

enum ResultStatus {
  pass @0;
  buildError @1;
  runtimeError @2;
  outputMismatch @3;
  toolchainMissing @4;
  missingImplementation @5;
}

enum ValidationErrorCode {
  invalidStatus @0;
  missingMachine @1;
  emptySamplesOnPass @2;
  unexpectedErrorOnPass @3;
  corruptSegmentFraming @4;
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
  medianMicroseconds @5 :UInt64;
  sampleMicroseconds @6 :List(UInt64);
  errorMessage :union {
    none @7 :Void;
    text @8 :Text;
  }
}

struct ValidationIssue {
  code @0 :ValidationErrorCode;
  fieldPath @1 :Text;
  detail @2 :Text;
}

struct RoundtripOutcome {
  result :union {
    accepted @0 :BenchmarkResult;
    rejected @1 :List(ValidationIssue);
  }
}

interface BenchmarkContract {
  validate @0 (payload :BenchmarkResult) -> (valid :Bool, issues :List(ValidationIssue));
  roundtrip @1 (payload :BenchmarkResult) -> (outcome :RoundtripOutcome);
}
