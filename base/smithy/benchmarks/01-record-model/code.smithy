$version: "2.0"

namespace codework.benchmark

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

list MicrosecondSamples {
    member: NonNegativeLong
}

structure MachineMetadata {
    @required
    slug: String

    @required
    label: String

    @required
    processor: String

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

    toolchainVersion: String
    buildMicroseconds: NonNegativeLong
    binaryBytes: NonNegativeLong
    medianMicroseconds: NonNegativeLong
    minimumMicroseconds: NonNegativeLong
    maximumMicroseconds: NonNegativeLong
    meanMicroseconds: NonNegativeLong
    standardDeviationMicroseconds: NonNegativeLong

    @required
    sampleMicroseconds: MicrosecondSamples

    peakMemoryKilobytes: NonNegativeLong
    errorMessage: String
}
