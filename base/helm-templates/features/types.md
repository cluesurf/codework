# Helm templates Types

Static and dynamic typing inference narrowing and type computation.

## Dynamic typing

- Feature slug: `dynamic-typing`
- Support: built in

Determine applicable operations from values during execution.

## Null safety

- Feature slug: `null-safety`
- Support: workaround
- Reference: https://helm.sh/docs/chart_template_guide/

Prevent unchecked null dereferences through non-null types or explicit optionals.

## Static typing

- Feature slug: `static-typing`
- Support: unsupported
- Reference: https://helm.sh/docs/chart_template_guide/

Check expression types before execution.

## Type inference

- Feature slug: `type-inference`
- Support: unsupported
- Reference: https://helm.sh/docs/chart_template_guide/

Deduce expression and declaration types without explicit annotations.
