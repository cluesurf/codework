@0xa831d5c4e29b6174;

using Code = import "code.capnp";

const defaultMachine :Code.MachineMetadata = (
  slug = "workstation-arm64",
  label = "Workstation ARM64",
  processor = "Apple M-series",
  architecture = "arm64",
  operatingSystem = "darwin",
  memoryGigabytes = 64,
  coreCount = 16
);

const passFixture :Code.BenchmarkResult = (
  schemaVersion = 1,
  machine = .defaultMachine,
  language = "rust",
  benchmark = "02-prime-sieve",
  status = pass,
  toolchainVersion = "rustc 1.84.0",
  buildMicroseconds = 97300,
  medianMicroseconds = 3369,
  minimumMicroseconds = 3340,
  maximumMicroseconds = 3442,
  meanMicroseconds = 3384,
  standardDeviationMicroseconds = 36,
  sampleMicroseconds = [3340, 3361, 3369, 3408, 3442],
  peakMemoryKilobytes = 2976,
  errorMessage = (none = void)
);

const errorFixture :Code.BenchmarkResult = (
  schemaVersion = 1,
  machine = .defaultMachine,
  language = "rust",
  benchmark = "05-matrix-multiplication",
  status = runtimeError,
  toolchainVersion = "rustc 1.84.0",
  buildMicroseconds = 104200,
  sampleMicroseconds = [],
  peakMemoryKilobytes = 1920,
  errorMessage = (text = "input matrix file missing")
);
