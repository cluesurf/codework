# ASN.1

ASN.1 (Abstract Syntax Notation One, ITU-T X.680) is a formal data-structure notation used in X.509 certificates, TLS, SNMP, and telecommunications signaling. It separates abstract type and constraint definitions from standardized wire encoding rules including BER, DER, CER, PER, and OER.

## Implementation notes

- `01-record-model` defines `ResultStatus`, `MachineMetadata`, and `BenchmarkResult` with integer range constraints (`INTEGER (0..MAX)`), `SEQUENCE OF`, and `OPTIONAL` fields in `code.asn`, accompanied by formal ASN.1 value fixtures importing the module in `test.asn`.
- `02-roundtrip-contract` declares a canonical DER roundtrip envelope (`RoundtripRequest`, `RoundtripResponse`, and `ValidationErrorCode`) in `code.asn` and conformance value definitions in `test.asn`.

## Trade-offs

- Explicit range constraints and canonical DER encoding make ASN.1 well suited to cryptographic signing and deterministic verification, while notation complexity and multiple encoding rule families require careful parser selection.
