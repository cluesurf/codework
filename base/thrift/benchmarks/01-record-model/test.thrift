include "code.thrift"

namespace * codework.benchmark.test

struct RecordAssertion {
  1: required string name,
  2: required code.BenchmarkResult record,
  3: required code.ResultStatus expected_status,
  4: required i32 expected_sample_count,
  5: required bool expect_error_message
}

const code.MachineMetadata DEFAULT_MACHINE = {
  "slug": "workstation-arm64",
  "label": "Workstation ARM64",
  "processor": "Apple M-series",
  "architecture": "arm64",
  "operating_system": "darwin",
  "memory_gigabytes": 64,
  "core_count": 16
}

const code.BenchmarkResult PASS_FIXTURE = {
  "schema_version": 1,
  "machine": {
    "slug": "workstation-arm64",
    "label": "Workstation ARM64",
    "processor": "Apple M-series",
    "architecture": "arm64",
    "operating_system": "darwin",
    "memory_gigabytes": 64,
    "core_count": 16
  },
  "language": "rust",
  "benchmark": "02-prime-sieve",
  "status": code.ResultStatus.PASS,
  "build_microseconds": 97300,
  "median_microseconds": 3369,
  "sample_microseconds": [3340, 3361, 3369, 3408, 3442]
}
