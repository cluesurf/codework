# IllI

IllI is a Brainfuck-inspired esoteric programming language by KabutoEbi restricted strictly to eight visually confusable characters (`i`, `I`, `l`, `1`, `!`, `|`, `[`, `]`) running on a bidirectionally expandable wrapping 8-bit tape.

## Implementation notes

- Upstream public repository: [KabutoEbi/IllI](https://github.com/KabutoEbi/IllI).
- Reference interpreter is a single dependency-free C11 file (`illi.c`) that rejects whitespace, trailing newlines, and any character outside the eight-symbol alphabet.

## Trade-offs

- Enforces a strict eight-character grammar with zero external build dependencies and bidirectional tape growth.
- Visually confusable instructions and disallowed whitespace make manual editing intentionally hostile.
