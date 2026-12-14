# HCL Types

Static and dynamic typing inference narrowing and type computation.

## Dynamic typing

- Feature slug: `dynamic-typing`
- Support: built in

Determine applicable operations from values during execution.

## Null safety

- Feature slug: `null-safety`
- Support: built in
- Reference: https://github.com/hashicorp/hcl/blob/main/hclsyntax/spec.md

Prevent unchecked null dereferences through non-null types or explicit optionals.

## Static typing

- Feature slug: `static-typing`
- Support: library
- Reference: https://github.com/hashicorp/hcl/blob/main/hclsyntax/spec.md

Check expression types before execution.

## Type inference

- Feature slug: `type-inference`
- Support: library
- Reference: https://github.com/hashicorp/hcl/blob/main/hclsyntax/spec.md

Deduce expression and declaration types without explicit annotations.
