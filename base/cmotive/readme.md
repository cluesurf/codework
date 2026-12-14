# CMotive

CMotive is an object-oriented systems programming language by Wzrd featuring capitalized keywords, `Name : Type` declarations, classes with `Overridable` virtual dispatch, `New`/`Delete` manual memory management, templates, exceptions, and package-qualified symbols.

## Implementation notes

- Upstream public repository: [CsmcWzrd/CMotive-CFrontEnd](https://github.com/CsmcWzrd/CMotive-CFrontEnd).
- Active frontend (`cmotive`, `cmotive++`, `cmotivepp`, `CMotiveSymsToDebugFile`) is implemented in C, lowering `.CMOT`/`.CMTV` sources to C and invoking the host C compiler across Linux, macOS, and Windows.
- Licensed under BSL-1.0.

## Trade-offs

- Exposes familiar C++-style classes, operator overloads, and manual memory control while lowering cleanly through C toolchains.
- Direct native codegen remains scaffolded rather than complete, and manual memory management carries no compile-time memory safety.
