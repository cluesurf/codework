# 01. Hello world

Baseline benchmark measuring toolchain setup, clean build speed, executable or bundle size, process startup latency, and minimum resident memory.

## Command-line interface

```text
<program>
```

Takes no required arguments.

## Required output

Print a single line to stdout:

```text
Hello, world!
```

## Validation rules

1. Exit code must be `0`.
2. Trimmed stdout must equal `Hello, world!` exactly.
