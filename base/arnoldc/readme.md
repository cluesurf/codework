# ArnoldC

ArnoldC is an imperative esoteric programming language by Lauri Hartikka whose entire keyword vocabulary consists of Arnold Schwarzenegger movie one-liners. Its Scala compiler uses Parboiled and ASM to emit executable JVM `.class` bytecode.

## Implementation notes

- Upstream public repository: [lhartikk/ArnoldC](https://github.com/lhartikk/ArnoldC).
- Supports 16-bit integer variables, conditionals, while loops, arithmetic/logical operators, methods, return values, and optional FreeTTS `-declaim` audio synthesis.

## Trade-offs

- Compiles cleanly to real JVM bytecode rather than a toy interpreter.
- Verbose multi-word keywords and lack of arrays, floats, or structs keep it strictly in the esoteric category.
