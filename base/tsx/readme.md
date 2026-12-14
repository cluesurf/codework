# TSX

TSX combines TypeScript static type checking with JSX element syntax. Component props, discriminated status unions, and element attributes are checked at compile time before transpiling down to JavaScript runtime calls.

## Implementation notes

- `01-structured-document` declares explicit `BenchmarkRow` and `BenchmarkSummaryProps` interfaces for the summary card component, enforcing numeric types on aligned tabular columns while relying on JSX escaping for `<`, `>`, and `&`.
- `02-component-or-theme` uses narrow union types (`RunStatus = "pass" | "fail" | "empty"` and `ThemeMode = "light" | "dark"`) with an exhaustive `Record<RunStatus, string>` label table and conditional rendering for empty versus populated lists.
- `test.mjs` transpiles `code.tsx` via `esbuild` into `{buildDirectory}/component.mjs` and renders both states with `react-dom/server` (`renderToStaticMarkup`), verifying HTML escaping and state output.

## Trade-offs

- Static prop checking and exhaustive union types prevent mismatched status values and malformed attribute keys before runtime.
- Type annotations add compile-time tooling overhead and are erased during JavaScript emission, so untrusted external payloads still require runtime validation.
