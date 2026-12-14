namespace * codework.contract

enum ResultStatus {
  PASS = 1,
  BUILD_ERROR = 2,
  RUNTIME_ERROR = 3,
  OUTPUT_MISMATCH = 4,
  TOOLCHAIN_MISSING = 5,
  MISSING_IMPLEMENTATION = 6
}

enum ValidationErrorCode {
  INVALID_STATUS = 1,
  NEGATIVE_DURATION = 2,
  MISSING_MACHINE = 3,
  EMPTY_SAMPLES_ON_PASS = 4,
  UNEXPECTED_ERROR_ON_PASS = 5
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
  6: optional i64 median_microseconds,
  7: required list<i64> sample_microseconds,
  8: optional string error_message
}

exception ValidationException {
  1: required ValidationErrorCode code,
  2: required string field_name,
  3: required string detail
}

service BenchmarkContractService {
  BenchmarkResult roundtripResult(1: BenchmarkResult input) throws (1: ValidationException invalid),
  bool validateResult(1: BenchmarkResult input) throws (1: ValidationException invalid)
}
