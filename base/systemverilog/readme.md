# SystemVerilog

SystemVerilog (IEEE 1800-2017) extends Verilog with unified four-state `logic` types, enumerated opcodes, explicit synthesis intent blocks (`always_comb` and `always_ff`), packages, and assertion constructs for both silicon RTL and verification testbenches.

## Implementation notes

- Each `code.sv` defines synthesizable RTL with `logic`, `always_comb`, `always_ff`, and explicit `typedef enum` opcodes where applicable.
- Each `test.sv` defines a top-level `testbench` module checked with immediate assertions and compiled into a native simulator binary via `verilator --binary`.
- `03-crc32-pipeline` verifies the IEEE 802.3 reflected CRC-32 check vector `"123456789"` (`0xCBF43926`) and confirms strobe hold and synchronous reset behavior.

## Trade-offs

- `always_comb` and `always_ff` catch latch inference and multiple-driver bugs at compile time, while the full IEEE 1800 standard is large and simulator support varies across verification-only constructs.
