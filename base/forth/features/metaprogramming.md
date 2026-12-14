# Forth Metaprogramming

Macros staging compile-time execution and syntax extension.

## Defining words

- Feature slug: `defining-words`
- Support: built in

Create dictionary entries with customized execution behavior.

## Immediate words

- Feature slug: `immediate-words`
- Support: built in
- Reference: https://forth-standard.org/standard/core/IMMEDIATE

Execute selected dictionary entries while compiling other words.

## Postponed compilation

- Feature slug: `postponed-compilation`
- Support: built in
- Reference: https://forth-standard.org/standard/core/POSTPONE

Compile the compilation semantics of another word.

## Stack effect signatures

- Feature slug: `stack-effect-signatures`
- Support: built in
- Reference: https://docs.factorcode.org/content/article-effects.html

Describe consumed and produced stack items.

## Compile time execution

- Feature slug: `compile-time-execution`
- Support: built in

Run ordinary language computations during compilation.

## Runtime evaluation

- Feature slug: `runtime-evaluation`
- Support: built in

Evaluate language text or forms during execution.

## Syntax extensions

- Feature slug: `syntax-extensions`
- Support: built in

Introduce new grammar productions linked to expansion code.
