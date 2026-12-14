# Scheme

Scheme benchmark suite implemented for Chez Scheme (`chez --script`).

## Notes

- Targets R6RS and Chez Scheme standard libraries with zero external packages.
- Dense `f64` arrays use contiguous bytevectors (`bytevector-ieee-double-native-ref` and `bytevector-ieee-double-native-set!`) and concurrent HTTP I/O uses POSIX `poll` over BSD sockets via `foreign-procedure`.
