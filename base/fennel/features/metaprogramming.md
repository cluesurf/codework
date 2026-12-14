# Fennel Metaprogramming

Macros staging compile-time execution and syntax extension.

## Phase separation

- Feature slug: `phase-separation`
- Support: built in

Distinguish bindings used during expansion from runtime bindings.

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

## Runtime evaluation

- Feature slug: `runtime-evaluation`
- Support: built in

Evaluate language text or forms during execution.

## Splicing

- Feature slug: `splicing`
- Support: built in
- Reference: https://elixir.hexdocs.pm/quote-and-unquote.html

Insert several generated elements into an enclosing form.
