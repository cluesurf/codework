# Racket Metaprogramming

Macros staging compile-time execution and syntax extension.

## Phase separation

- Feature slug: `phase-separation`
- Support: built in

Distinguish bindings used during expansion from runtime bindings.

## Reader languages

- Feature slug: `reader-languages`
- Support: built in
- Reference: https://docs.racket-lang.org/guide/hash-lang_reader.html

Let a file select a language specific reader and expander.

## Syntax objects

- Feature slug: `syntax-objects`
- Support: built in

Carry lexical context and source locations along with forms.

## Syntax parameters

- Feature slug: `syntax-parameters`
- Support: built in

Rebind a macro’s behavior inside a lexical region.

## Hygienic macros

- Feature slug: `hygienic-macros`
- Support: built in

Preserve binding relationships across expansion.

## Procedural macros

- Feature slug: `procedural-macros`
- Support: built in

Execute code over syntax to produce replacement syntax.
