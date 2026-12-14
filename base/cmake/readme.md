# CMake

CMake is a cross-platform meta-build language that describes targets, compile flags, and dependency graphs and generates Ninja, Make, Xcode, or Visual Studio project files.

## Implementation notes

- Evaluated directly in offline script mode via `cmake -P` with no C compiler invocation required.
- Reusable functions and graph definitions live in `code.cmake`, included and verified by `test.cmake` using `message(FATAL_ERROR ...)` assertions.
- Multi-environment service resolution uses `cmake_parse_arguments` to layer base defaults, `dev` and `prod` presets, and explicit caller overrides.
- Policy validation and 3-stage topological DAG ordering use pure CMake lists, regular expression checks, and `PARENT_SCOPE` output variables.

## Trade-offs

- Broad compiler and generator portability makes CMake standard across native C and C++ ecosystems.
- Everything-is-a-string variable semantics, semicolon-delimited lists, and explicit `PARENT_SCOPE` propagation require disciplined scoping.
