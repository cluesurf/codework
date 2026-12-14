$version: "2.0"

namespace codework.contract.test

use codework.contract#BenchmarkResult
use codework.contract#ValidationException

service RoundtripConformanceRunner {
    version: "2026-12-01"
    operations: [ExecuteRoundtripVector]
}

@examples([
    {
        title: "ValidPassRoundtrip"
        input: {
            payload: {
                schemaVersion: 1
                machine: {
                    slug: "linux-x64"
                    architecture: "x64"
                    operatingSystem: "linux"
                    memoryGigabytes: 32
                    coreCount: 8
                }
                language: "c"
                benchmark: "02-prime-sieve"
                status: "pass"
                medianMicroseconds: 2400
                sampleMicroseconds: [2390, 2400, 2420]
            }
        }
        output: {
            valid: true
            payload: {
                schemaVersion: 1
                machine: {
                    slug: "linux-x64"
                    architecture: "x64"
                    operatingSystem: "linux"
                    memoryGigabytes: 32
                    coreCount: 8
                }
                language: "c"
                benchmark: "02-prime-sieve"
                status: "pass"
                medianMicroseconds: 2400
                sampleMicroseconds: [2390, 2400, 2420]
            }
        }
    }
    {
        title: "InvalidErrorMessageOnPass"
        input: {
            payload: {
                schemaVersion: 1
                machine: {
                    slug: "linux-x64"
                    architecture: "x64"
                    operatingSystem: "linux"
                    memoryGigabytes: 32
                    coreCount: 8
                }
                language: "c"
                benchmark: "02-prime-sieve"
                status: "pass"
                sampleMicroseconds: []
                errorMessage: "unexpected error text"
            }
        }
        error: {
            shapeId: ValidationException
            content: {
                message: "benchmark result failed contract validation"
                issues: [
                    {
                        code: "empty_samples_on_pass"
                        fieldPath: "payload.sampleMicroseconds"
                        detail: "pass requires at least one timing sample"
                    }
                    {
                        code: "unexpected_error_on_pass"
                        fieldPath: "payload.errorMessage"
                        detail: "pass must omit errorMessage"
                    }
                ]
            }
        }
    }
])
operation ExecuteRoundtripVector {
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
