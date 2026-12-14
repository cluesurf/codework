$version: "2.0"

namespace codework.benchmark.test

use codework.benchmark#BenchmarkResult

service RecordModelVerifier {
    version: "2026-12-01"
    operations: [InspectRecord]
}

@readonly
@examples([
    {
        title: "PassRecordFixture"
        input: {
            record: {
                schemaVersion: 1
                machine: {
                    slug: "workstation-arm64"
                    label: "Workstation ARM64"
                    processor: "Apple M-series"
                    architecture: "arm64"
                    operatingSystem: "darwin"
                    memoryGigabytes: 64
                    coreCount: 16
                }
                language: "rust"
                benchmark: "02-prime-sieve"
                status: "pass"
                toolchainVersion: "rustc 1.84.0"
                buildMicroseconds: 97300
                medianMicroseconds: 3369
                sampleMicroseconds: [3340, 3361, 3369, 3408, 3442]
                peakMemoryKilobytes: 2976
            }
        }
        output: {
            valid: true
            sampleCount: 5
        }
    }
    {
        title: "RuntimeErrorRecordFixture"
        input: {
            record: {
                schemaVersion: 1
                machine: {
                    slug: "workstation-arm64"
                    label: "Workstation ARM64"
                    processor: "Apple M-series"
                    architecture: "arm64"
                    operatingSystem: "darwin"
                    memoryGigabytes: 64
                    coreCount: 16
                }
                language: "rust"
                benchmark: "05-matrix-multiplication"
                status: "runtime_error"
                sampleMicroseconds: []
                errorMessage: "input matrix file missing"
            }
        }
        output: {
            valid: true
            sampleCount: 0
        }
    }
])
operation InspectRecord {
    input := {
        @required
        record: BenchmarkResult
    }
    output := {
        @required
        valid: Boolean

        @required
        sampleCount: Integer
    }
}
