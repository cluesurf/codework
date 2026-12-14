$version: "2.0"

namespace codework.contract

@range(min: 0)
long NonNegativeLong

@range(min: 1)
integer PositiveInteger

enum ResultStatus {
    PASS = "pass"
    BUILD_ERROR = "build_error"
    RUNTIME_ERROR = "runtime_error"
    OUTPUT_MISMATCH = "output_mismatch"
    TOOLCHAIN_MISSING = "toolchain_missing"
    MISSING_IMPLEMENTATION = "missing_implementation"
}

enum ValidationErrorCode {
    INVALID_STATUS = "invalid_status"
    NEGATIVE_DURATION = "negative_duration"
    MISSING_MACHINE = "missing_machine"
    EMPTY_SAMPLES_ON_PASS = "empty_samples_on_pass"
    UNEXPECTED_ERROR_ON_PASS = "unexpected_error_on_pass"
}

list MicrosecondSamples {
    member: NonNegativeLong
}

structure MachineMetadata {
    @required
    slug: String

    @required
    architecture: String

    @required
    operatingSystem: String

    @required
    memoryGigabytes: PositiveInteger

    @required
    coreCount: PositiveInteger
}

structure BenchmarkResult {
    @required
    schemaVersion: PositiveInteger

    @required
    machine: MachineMetadata

    @required
    language: String

    @required
    benchmark: String

    @required
    status: ResultStatus

    medianMicroseconds: NonNegativeLong

    @required
    sampleMicroseconds: MicrosecondSamples

    errorMessage: String
}

structure ValidationIssue {
    @required
    code: ValidationErrorCode

    @required
    fieldPath: String

    @required
    detail: String
}

list ValidationIssueList {
    member: ValidationIssue
}

@error("client")
@httpError(422)
structure ValidationException {
    @required
    message: String

    @required
    issues: ValidationIssueList
}

service BenchmarkContract {
    version: "2026-12-01"
    operations: [RoundtripResult]
}

@http(method: "POST", uri: "/v1/results/roundtrip", code: 200)
operation RoundtripResult {
    input := {
        @required
        payload: BenchmarkResult
    }
    output := {
        @required
        valid: Boolean

        @required
        payload: BenchmarkResult
    }
    errors: [ValidationException]
}
