namespace * codework.benchmark

enum ResultStatus {
  PASS = 1,
  BUILD_ERROR = 2,
  RUNTIME_ERROR = 3,
  OUTPUT_MISMATCH = 4,
  TOOLCHAIN_MISSING = 5,
  MISSING_IMPLEMENTATION = 6
}

struct MachineMetadata {
  1: required string slug,
  2: required string label,
  3: required string processor,
  4: required string architecture,
  5: required string operating_system,
  6: required i32 memory_gigabytes,
  7: required i32 core_count
}

struct BenchmarkResult {
  1: required i32 schema_version = 1,
  2: required MachineMetadata machine,
  3: required string language,
  4: required string benchmark,
  5: required ResultStatus status,
  6: optional string toolchain_version,
  7: optional i64 build_microseconds,
  8: optional i64 binary_bytes,
  9: optional i64 median_microseconds,
  10: optional i64 minimum_microseconds,
  11: optional i64 maximum_microseconds,
  12: optional i64 mean_microseconds,
  13: optional i64 standard_deviation_microseconds,
  14: required list<i64> sample_microseconds,
  15: optional i64 peak_memory_kilobytes,
  16: optional string error_message
}
