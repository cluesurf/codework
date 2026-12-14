# VHDL

VHDL (IEEE 1076-2008) is a strongly typed hardware description language separating `entity` port interfaces from `architecture` implementations. Explicit `ieee.numeric_std` unsigned and signed types catch bit-width and arithmetic mismatches during analysis rather than silently truncating signals.

## Implementation notes

- Each `code.vhd` defines a synthesizable `entity` and `architecture rtl` using `ieee.std_logic_1164` and `ieee.numeric_std`, while `test.vhd` defines a self-checking `entity testbench` compiled and simulated with GHDL (`--std=08`).
- `02-fifo-sync` parameterizes `DATA_WIDTH` and `DEPTH_LOG2` via VHDL `generic` declarations with extra-MSB wrap pointers for `full` and `empty`.
- `03-crc32-pipeline` evaluates reflected IEEE 802.3 CRC-32 using a pure combinational function registered on `rising_edge(clock)` and verifies `"123456789"` produces `x"CBF43926"`.

## Trade-offs

- Strict static typing and explicit type conversions reduce silent width bugs in aerospace and FPGA pipelines, while boilerplate around `std_logic_vector` and `unsigned` conversions makes concise circuits longer than Verilog.
