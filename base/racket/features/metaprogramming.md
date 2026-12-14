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

## Compile time execution

- Feature slug: `compile-time-execution`
- Support: built in

Run ordinary language computations during compilation.

## Homoiconic forms

- Feature slug: `homoiconic-forms`
- Support: built in

Expose program structure using ordinary language data.

## Hygienic macros

- Feature slug: `hygienic-macros`
- Support: built in

Preserve binding relationships across expansion.

## Pattern macros

- Feature slug: `pattern-macros`
- Support: built in

Transform syntax with declarative pattern and template rules.

## Procedural macros

- Feature slug: `procedural-macros`
- Support: built in

Execute code over syntax to produce replacement syntax.

## Quasiquotation

- Feature slug: `quasiquotation`
- Support: built in

Construct syntax with evaluated holes.

## Quotation

- Feature slug: `quotation`
- Support: built in

Represent a form without evaluating it.

## Reader macros

- Feature slug: `reader-macros`
- Support: built in

Customize how source characters become forms.

## Runtime evaluation

- Feature slug: `runtime-evaluation`
- Support: built in

Evaluate language text or forms during execution.

## Splicing

- Feature slug: `splicing`
- Support: built in
- Reference: https://elixir.hexdocs.pm/quote-and-unquote.html

Insert several generated elements into an enclosing form.

## Syntax extensions

- Feature slug: `syntax-extensions`
- Support: built in

Introduce new grammar productions linked to expansion code.
