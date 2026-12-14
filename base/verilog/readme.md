# Verilog

Verilog (IEEE 1364-2005) is an event-driven hardware description language used to model, simulate, and synthesize digital logic at the register-transfer level. It distinguishes continuous assignments, combinational `always @(*)` blocks with blocking `=`, and clocked `always @(posedge clock)` flip-flops with non-blocking `<=`.

## Implementation notes

- Every `code.v` contains synthesizable Verilog-2001 RTL without simulator-only system tasks, while `test.v` provides a self-checking testbench compiled with `iverilog -g2005` and executed via `vvp`.
- `01-alu-combinational` implements a 32-bit combinational ALU supporting `ADD`, `SUB`, `AND`, `OR`, `XOR`, and `zero_flag`.
- `02-fifo-sync` uses extra-MSB wrap pointers to separate `full` and `empty` cleanly across parameterized power-of-two depths.
- `03-crc32-pipeline` computes IEEE 802.3 reflected CRC-32 one byte per valid clock cycle and verifies the standard `"123456789"` check value (`0xCBF43926`).

## Trade-offs

- Concise bit-vector syntax and universal EDA simulator support make Verilog widely portable, while implicit wire sizing and loose type rules require discipline to prevent unintentional latches and width truncation.
