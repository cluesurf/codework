# Alphabet

Enable developers and learners to write the same program across English, Amharic, Spanish, French, and German while also defining custom compiled languages via .forge specifications. Pairs compact single-letter or localized human-language keywords and numeric type IDs in a C++17 VM and AOT compiler with Alphabet Forge for generating standalone languages, LSPs, and WebAssembly IDEs.

## Implementation notes

- Upstream public repository: [fraol163/alphabet](https://github.com/fraol163/alphabet).
- Alphabet is written in C++17 and lets programmers author identical ASTs in English, Amharic, Spanish, French, or German alongside a VM and native AOT backend.
- It also ships Alphabet Forge (`.forge`) to generate custom standalone languages, LSP servers, and WebAssembly playgrounds.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Multilingual keyword tables and Forge language generation lower entry barriers for non-English learners and custom DSL builders.
- Single-letter keywords and numeric type IDs trade immediate readability for compact cross-locale representation.
