include "code.thrift"

namespace * codework.contract.test

struct RoundtripCase {
  1: required string case_id,
  2: required code.BenchmarkResult payload,
  3: required bool expect_valid,
  4: optional code.ValidationErrorCode expected_error
}

struct RoundtripSuite {
  1: required list<RoundtripCase> cases
}
