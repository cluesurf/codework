# Bicep

Bicep is a declarative, statically typed infrastructure-as-code domain-specific language that compiles directly to Microsoft Azure Resource Manager (ARM) JSON templates. Resource dependencies are inferred from symbolic references or declared explicitly with `dependsOn`, and templates execute without separate client-side state files.

## Implementation notes

- Implements all three Infrastructure, Configuration, Policy, and Build domain pack benchmarks (`01-service-manifest`, `02-policy-validation`, `03-dependency-dag`) using pure Bicep modules and declarations with zero external provider fetches.
- Each benchmark isolates the reusable deployment template in `code.bicep` and places verification test cases and `assert` declarations in `test.bicep`.
- `01-service-manifest` computes `dev` and `prod` presets with optional parameter overrides using coalescing expressions. `02-policy-validation` enforces TCP port bounds, production replica minimums, non-root execution, and non-empty image tags through parameter decorators and `assert` statements. `03-dependency-dag` encodes a deterministic three-stage `compile`, `test`, and `package` build graph.

## Omitted benchmarks and trade-offs

The general-purpose POSIX CLI suite (`01-hello-world` through `08-image-processing`) is omitted because Bicep is a non-Turing-complete declarative template compiler targeting ARM JSON rather than an imperative runtime. Direct ARM compilation eliminates state-file drift on Azure at the cost of tying resource schemas to Azure Resource Manager.
