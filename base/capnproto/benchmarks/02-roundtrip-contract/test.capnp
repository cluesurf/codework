@0xc592f1b8d47a0389;

using Code = import "code.capnp";

struct RoundtripVector {
  caseId @0 :Text;
  payload @1 :Code.BenchmarkResult;
  expectValid @2 :Bool;
  expectedErrorCodes @3 :List(Code.ValidationErrorCode);
}

const conformanceVectors :List(RoundtripVector) = [
  (
    caseId = "valid_pass",
    payload = (
      schemaVersion = 1,
      machine = (
        slug = "linux-x64",
        label = "Linux x64",
        processor = "AMD EPYC",
        architecture = "x64",
        operatingSystem = "linux",
        memoryGigabytes = 32,
        coreCount = 8
      ),
      language = "c",
      benchmark = "02-prime-sieve",
      status = pass,
      medianMicroseconds = 2400,
      sampleMicroseconds = [2390, 2400, 2420],
      errorMessage = (none = void)
    ),
    expectValid = true,
    expectedErrorCodes = []
  ),
  (
    caseId = "invalid_error_on_pass",
    payload = (
      schemaVersion = 1,
      machine = (
        slug = "linux-x64",
        label = "Linux x64",
        processor = "AMD EPYC",
        architecture = "x64",
        operatingSystem = "linux",
        memoryGigabytes = 32,
        coreCount = 8
      ),
      language = "c",
      benchmark = "02-prime-sieve",
      status = pass,
      medianMicroseconds = 2400,
      sampleMicroseconds = [],
      errorMessage = (text = "contradictory error")
    ),
    expectValid = false,
    expectedErrorCodes = [emptySamplesOnPass, unexpectedErrorOnPass]
  )
];
